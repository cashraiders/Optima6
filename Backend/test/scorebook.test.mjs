import test from "node:test";
import assert from "node:assert/strict";
import { chefID, localScores, rankedRows, registerScore, validTrial } from "../lib/scorebook.mjs";

test("the public identity is stable across UUID formatting", () => {
  const token = "017492ab-3229-46ee-beda-f19c13f4763e";
  assert.equal(chefID(token), chefID(token.toUpperCase()));
  assert.notEqual(chefID(token), token);
});

test("only catalog contests can create a scoreboard", () => {
  assert.ok(validTrial("mise-trial-001"));
  assert.ok(validTrial("mise-trial-096"));
  for (const invalid of ["mise-trial-097", "mise-trial-99", "mise-trial-000", null]) {
    assert.equal(validTrial(invalid), false);
  }
});

test("standings retain one personal best, break ties consistently and stop at 25", async () => {
  const store = localScores();
  for (let index = 0; index < 30; index++) {
    await registerScore(store, "mise-trial-001", String(index).padStart(3, "0"), 70 + index);
  }
  const board = (await store.read("mise-trial-001")).data.rows;
  assert.equal(board.length, 25);
  assert.equal(board[0].score, 99);
  assert.equal(board.at(-1).score, 75);
  assert.strictEqual(rankedRows(board, "030", 45), board);
  assert.strictEqual(rankedRows(board, "029", 90), board);
  const tie = rankedRows(board, "005", 99);
  assert.equal(tie[0].id, "005");
  assert.equal(tie[1].id, "029");
});

test("concurrent saves on separate clients preserve both results", async () => {
  const store = localScores();
  await Promise.all([
    registerScore(store, "mise-trial-002", "one", 87),
    registerScore(store, "mise-trial-002", "two", 93),
    registerScore(store, "mise-trial-002", "one", 97)
  ]);
  assert.deepEqual((await store.read("mise-trial-002")).data.rows, [
    { id: "one", score: 97 }, { id: "two", score: 93 }
  ]);
});
