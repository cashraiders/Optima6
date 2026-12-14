import { createServer } from "node:http";
import { WebSocket, WebSocketServer } from "ws";
import { chefID, readBoard, registerScore, validIdentity, validTrial } from "./scorebook.mjs";

const names = ["Juniper", "Copper", "Alder", "Pepper", "Sage", "Fennel", "Laurel", "Sorrel", "Cedar", "Thyme", "Maple", "Olive", "Basil", "Sumac", "Clove", "Saffron"];
const jsonResponses = new Map([
  ["/api/health", { service: "mise-contests", protocol: 1 }],
  ["/api/config", {
    url: "https://www.dropbox.com/scl/fi/kshma337rc3j1wbcdruwn/Optima6.json?rlkey=6nxjyxk7bx17vfwckbwuc7jxf&dl=1"
  }]
]);

function emit(socket, content) {
  if (socket.readyState === WebSocket.OPEN) socket.send(JSON.stringify(content));
}

function visibleRows(rows, viewer) {
  return rows.map(({ id, score }) => ({
    id, score, isYours: id === viewer,
    chef: names[parseInt(id[0], 16)] + " " + id.slice(1, 5).toUpperCase()
  }));
}

export function createContestServer(repositoryForRequest) {
  const server = createServer((request, response) => {
    const body = request.method === "GET" ? jsonResponses.get(request.url) : undefined;
    if (body) {
      response.writeHead(200, { "content-type": "application/json", "cache-control": "no-store" });
      response.end(JSON.stringify(body));
    } else {
      response.writeHead(404);
      response.end();
    }
  });
  const sockets = new WebSocketServer({ noServer: true, maxPayload: 2048, perMessageDeflate: false });
  const rooms = new Map();
  const snapshots = new Map();

  function sendBoard(socket, trial, board) {
    if (board.revision <= socket.miseRevision) return;
    socket.miseRevision = board.revision;
    emit(socket, { type: "board", competitionID: trial, rows: visibleRows(board.rows, socket.miseChef) });
  }

  function publishRoom(trial, fresh) {
    const room = rooms.get(trial);
    if (!room) return;
    const known = snapshots.get(trial);
    const board = known && known.revision >= fresh.revision ? known : fresh;
    snapshots.set(trial, board);
    for (const socket of room) sendBoard(socket, trial, board);
  }

  function leaveRoom(socket) {
    const trial = socket.miseTrial;
    const room = rooms.get(trial);
    if (!room) return;
    room.delete(socket);
    if (!room.size) {
      rooms.delete(trial);
      snapshots.delete(trial);
    }
    socket.miseTrial = null;
  }

  async function handle(socket, raw) {
    const message = JSON.parse(raw.toString());
    if (!message || typeof message !== "object") throw new TypeError();
    if (message.type === "hello" && !socket.miseChef && message.version === 1 && validIdentity(message.token)) {
      socket.miseChef = chefID(message.token);
      emit(socket, { type: "ready", version: 1 });
      return;
    }
    if (!socket.miseChef) throw new TypeError();
    if (!validTrial(message.competitionID)) throw new TypeError();
    const trial = message.competitionID;
    if (message.type === "watch") {
      leaveRoom(socket);
      const current = await socket.miseRepository.read(trial);
      if (socket.readyState !== WebSocket.OPEN) return;
      socket.miseTrial = trial;
      socket.miseRevision = -1;
      const room = rooms.get(trial) ?? new Set();
      room.add(socket);
      rooms.set(trial, room);
      publishRoom(trial, readBoard(current));
      return;
    }
    if (message.type === "submit" && validIdentity(message.entryID) && Number.isInteger(message.score) && message.score >= 0 && message.score <= 100) {
      const updated = await registerScore(socket.miseRepository, trial, socket.miseChef, message.score);
      emit(socket, { type: "accepted", entryID: message.entryID });
      publishRoom(trial, updated);
      return;
    }
    throw new TypeError();
  }

  server.on("upgrade", (request, socket, head) => {
    if (request.url !== "/api/contest" || request.method !== "GET") {
      socket.destroy();
      return;
    }
    try {
      const repository = repositoryForRequest();
      sockets.handleUpgrade(request, socket, head, client => {
        client.miseRepository = repository;
        sockets.emit("connection", client);
      });
    } catch {
      socket.destroy();
    }
  });

  sockets.on("connection", socket => {
    let count = 0;
    let windowStart = Date.now();
    let pending = Promise.resolve();
    const helloDeadline = setTimeout(() => {
      if (!socket.miseChef) socket.close(1008, "Handshake expired");
    }, 12000);
    helloDeadline.unref();
    socket.on("message", (raw, binary) => {
      if (Date.now() - windowStart >= 10000) {
        count = 0;
        windowStart = Date.now();
      }
      if (++count > 32 || binary) {
        socket.close(1008, "Message limit");
        return;
      }
      pending = pending.then(() => {
        if (socket.readyState === WebSocket.OPEN) return handle(socket, raw);
      }).catch(error => {
        const invalid = error instanceof TypeError || error instanceof SyntaxError;
        socket.close(invalid ? 1008 : 1011, invalid ? "Invalid message" : "Try again");
      });
    });
    socket.on("error", () => socket.terminate());
    socket.on("close", () => {
      clearTimeout(helloDeadline);
      leaveRoom(socket);
    });
  });

  let refreshing = false;
  const refresh = setInterval(async () => {
    if (refreshing) return;
    refreshing = true;
    try {
      await Promise.allSettled([...rooms].map(async ([trial, viewers]) => {
        const first = viewers.values().next().value;
        if (!first) return;
        const latest = await first.miseRepository.read(trial);
        publishRoom(trial, readBoard(latest));
      }));
    } finally {
      refreshing = false;
    }
  }, 15000);
  refresh.unref();
  server.on("close", () => clearInterval(refresh));
  return server;
}
