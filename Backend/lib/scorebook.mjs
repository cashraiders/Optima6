import { createHash } from "node:crypto";

const maximumRows = 25;
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export function validIdentity(value) {
  return typeof value === "string" && uuid.test(value);
}

export function validTrial(value) {
  if (typeof value !== "string" || !/^mise-trial-\d{3}$/.test(value)) return false;
  const number = Number(value.slice(-3));
  return number >= 1 && number <= 96;
}

export function chefID(token) {
  return createHash("sha256").update("mise-standings-v1:" + token.toLowerCase()).digest("hex").slice(0, 24);
}

export function rankedRows(previous, id, score) {
  const personalBest = previous.find(row => row.id === id);
  if (personalBest && personalBest.score >= score) return previous;
  const next = previous.filter(row => row.id !== id);
  next.push({ id, score });
  next.sort((left, right) => right.score - left.score || left.id.localeCompare(right.id));
  const top = next.slice(0, maximumRows);
  return top.some(row => row.id === id) ? top : previous;
}

export function readBoard(entry) {
  const data = entry?.data;
  if (Array.isArray(data)) return { revision: 1, rows: data };
  return data ?? { revision: 0, rows: [] };
}

export async function registerScore(repository, trial, chef, score) {
  for (let attempt = 0; attempt < 8; attempt++) {
    const current = await repository.read(trial);
    const previous = readBoard(current);
    const rows = rankedRows(previous.rows, chef, score);
    if (previous.rows === rows) return previous;
    const updated = { revision: previous.revision + 1, rows };
    if (await repository.replace(trial, current?.etag, updated)) return updated;
  }
  throw new Error("Scorebook busy");
}

export function localScores() {
  const entries = new Map();
  let stamp = 0;
  return {
    async read(trial) {
      return entries.get(trial) ?? null;
    },
    async replace(trial, expected, board) {
      if (entries.get(trial)?.etag !== expected) return false;
      entries.set(trial, { data: board, etag: String(++stamp) });
      return true;
    }
  };
}
