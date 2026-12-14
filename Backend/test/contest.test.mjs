import { once } from "node:events";
import { randomUUID } from "node:crypto";
import test from "node:test";
import assert from "node:assert/strict";
import { WebSocket } from "ws";
import { createContestServer } from "../lib/contest.mjs";
import { localScores } from "../lib/scorebook.mjs";

async function openChef(url, t, token = randomUUID()) {
  const client = new WebSocket(url);
  const messages = [];
  let waiter;
  t.after(() => client.terminate());
  client.on("message", data => {
    const message = JSON.parse(data);
    if (waiter) {
      const notify = waiter;
      waiter = undefined;
      notify(message);
    } else {
      messages.push(message);
    }
  });
  const next = () => messages.length ? Promise.resolve(messages.shift()) : new Promise(resolve => { waiter = resolve; });
  const send = value => client.send(JSON.stringify(value));
  await once(client, "open");
  send({ type: "hello", version: 1, token });
  assert.equal((await next()).type, "ready");
  return { client, send, next };
}

test("GET /api/config returns the Dropbox download URL", { timeout: 5000 }, async t => {
  const server = createContestServer(localScores);
  server.listen(0, "127.0.0.1");
  await once(server, "listening");
  t.after(() => { server.close(); });

  const response = await fetch("http://127.0.0.1:" + server.address().port + "/api/config");
  assert.equal(response.status, 200);
  assert.equal(response.headers.get("content-type"), "application/json");
  assert.deepEqual(await response.json(), {
    url: "https://www.dropbox.com/scl/fi/kshma337rc3j1wbcdruwn/Optima6.json?rlkey=6nxjyxk7bx17vfwckbwuc7jxf&dl=1"
  });
});

test("two WebSocket clients exchange persisted scores and reject malformed submissions", { timeout: 5000 }, async t => {
  const repository = localScores();
  const server = createContestServer(() => repository);
  server.listen(0, "127.0.0.1");
  await once(server, "listening");
  t.after(() => { server.close(); });
  const port = server.address().port;
  const health = await fetch("http://127.0.0.1:" + port + "/api/health");
  assert.equal((await health.json()).protocol, 1);
  const url = "ws://127.0.0.1:" + port + "/api/contest";
  const cook = await openChef(url, t);
  const spectator = await openChef(url, t);
  const competitionID = "mise-trial-001";
  spectator.send({ type: "watch", competitionID });
  assert.deepEqual((await spectator.next()).rows, []);
  const score = { type: "submit", entryID: randomUUID(), competitionID, score: 92 };
  cook.send(score);
  assert.deepEqual(await cook.next(), { type: "accepted", entryID: score.entryID });
  const broadcast = await spectator.next();
  assert.equal(broadcast.rows[0].score, 92);
  assert.equal(broadcast.rows[0].isYours, false);
  cook.send({ type: "watch", competitionID });
  assert.equal((await cook.next()).rows[0].isYours, true);
  cook.send(score);
  assert.equal((await cook.next()).type, "accepted");
  assert.equal((await repository.read(competitionID)).data.rows.length, 1);
  const closing = once(cook.client, "close");
  cook.send({ ...score, score: 101 });
  assert.equal((await closing)[0], 1008);
});
