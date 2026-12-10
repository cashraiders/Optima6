import { createContestServer } from "./contest.mjs";
import { localScores } from "./scorebook.mjs";

const scores = localScores();
const server = createContestServer(() => scores);
server.listen(Number(process.env.PORT ?? 8789), "127.0.0.1", () => {
  console.log("Mise local contest service listening at ws://127.0.0.1:" + server.address().port + "/api/contest");
});
