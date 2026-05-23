# n8n on Render

Self-hosted [n8n](https://n8n.io) deployed on [Render](https://render.com) as a Docker web service with a persistent disk for SQLite, credentials, and the encryption key.

The entire deploy is defined in [`render.yaml`](render.yaml). No custom Dockerfile, no build step — Render pulls the official `docker.n8n.io/n8nio/n8n` image directly.

## Deploy

1. Make sure this repo is pushed to GitHub (already done).
2. In the [Render dashboard](https://dashboard.render.com): **New → Blueprint** → connect this repo → **Apply**.
3. Wait ~3 minutes for the image to pull and n8n to start.
4. Open `https://n8n-<hash>.onrender.com` (the URL Render shows on the service page) and create your owner account.

## After the first deploy — do these once

1. **Back up the encryption key.** In the Render dashboard, open the `n8n` service → **Environment** → reveal `N8N_ENCRYPTION_KEY` → copy it into a password manager. If you ever lose this key, every credential stored in n8n becomes un-decryptable, even if you still have the database. Treat it like a recovery secret.
2. **Set `WEBHOOK_URL`.** Add an env var on the service: `WEBHOOK_URL=https://<your-onrender-hostname>/` (include the trailing slash). This makes webhook nodes return the correct public URL. It's a manual step because Render assigns the hostname on first deploy, so the blueprint can't know it ahead of time.

## Upgrade n8n

Bump the image tag in `render.yaml`:

```yaml
image:
  url: docker.n8n.io/n8nio/n8n:1.116.0  # new version
```

Commit, push. Render redeploys. The disk (workflows, credentials, encryption key) is preserved across deploys.

## Plan and cost

Persistent disks require a paid Render instance. Minimum config:

- Web service: Starter (~$7/month)
- Disk: 1 GB (~$0.25/month)

The free plan can't attach disks, which means workflows would be wiped on every restart — not viable for n8n.

## Notes

- `disk.mountPath` is `/home/node`, not `/home/node/.n8n`. Mounting directly over `.n8n` would clobber the image's seed files. n8n creates `.n8n` underneath the mount path automatically.
- `N8N_RUNNERS_ENABLED=true` opts into n8n's task runners, silencing the deprecation warning shown on 1.x startup.
- `healthCheckPath: /healthz` lets Render detect hung deploys early.
