# Mise competition service

The iPhone game keeps a live top 25 for each of its 96 cooking competitions. Finishing a competition queues the local score. The app submits it with a randomly generated installation token, retries after a disconnect, and removes it from the outbox when the server confirms the save. Each chef has one personal best per competition. The public board displays a generated chef alias and a score. The host stores a derived public ID rather than the installation token.

## Publish the service

1. Sign in to the Netlify team that will own the service. Netlify Server currently requires a credit-based plan, including the credit-based Free plan, or an Enterprise plan with credits.
2. Drag the entire **Backend** folder into [Netlify Drop](https://app.netlify.com/drop). The signed-in source deployment installs the locked dependencies and builds the server on Node.js 24. Choose a public project if your team defaults to private projects.
3. Configure `meat.meatmasterapp.com` as the project's custom domain. The shipped app connects to `wss://meat.meatmasterapp.com/api/contest`. If the service moves to another domain, update the production URL in `MeatMaster/Network/MiseContestWire.swift` before building the iPhone app.
4. Open `https://meat.meatmasterapp.com/`. Its status page performs a real WebSocket handshake. An available service displays **WebSocket service is ready.** Future deployments can be dropped on the same project's Deploys page.

The service uses the Netlify Server entry point in `netlify/server/index.mjs` and Netlify Blobs with automatic site credentials. No separate database account, WebSocket provider or API key is required. The iPhone app starts offline immediately and the player never enters a URL or creates an account.

If the team uses a deployment workflow that publishes only static files, run `npx netlify-cli@27.20.1 deploy --build --prod` from this folder while signed in to the owning account and select the target project. The signed-out static Drop workflow serves only the public files. [Netlify Drop documentation](https://docs.netlify.com/start/quickstarts/netlify-drop-quickstart/) · [Netlify Server deployment](https://docs.netlify.com/build/server/get-started/) · [WebSocket support](https://docs.netlify.com/build/server/real-time/) · [Early Access availability](https://docs.netlify.com/build/server/#early-access)

## Local verification

From this folder with Node.js 24 or newer:

```sh
npm ci
npm test
npm start
```

Local mode listens on port 8789 on the loopback interface and keeps standings in memory until the process exits. Netlify deployment stores them across restarts. To exercise the local server from a Debug iPhone Simulator build, add the environment variable `MISE_LOCAL_CONTEST_PORT=8789` to the Run scheme. Device and Release builds use the secure production address.

`GET /api/health` returns the protocol version and service name. `/api/contest` upgrades to WebSocket. The server refreshes active rooms across Netlify instances every 15 seconds and pushes local changes immediately. Conditional writes preserve improvements from concurrent chefs. Score submissions are casual, client-reported game results.

`GET /api/config` returns a JSON object with a `url` field containing the Dropbox download link for `Optima6.json`.
