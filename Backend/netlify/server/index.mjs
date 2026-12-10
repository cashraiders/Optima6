import { getStore } from "@netlify/blobs";
import { createContestServer } from "../../lib/contest.mjs";

function contestRepository() {
  const scores = getStore("mise-contest-standings-v1");
  return {
    read(trial) {
      return scores.getWithMetadata(trial, { type: "json", consistency: "strong" });
    },
    async replace(trial, etag, rows) {
      const match = etag ? { onlyIfMatch: etag } : { onlyIfNew: true };
      const result = await scores.setJSON(trial, rows, match);
      return result.modified;
    }
  };
}

export default createContestServer(contestRepository);
