# sp-portfolio

My portfolio, a static page at https://sawyerpham.dev.

## Deploying

Every push to `main` goes live. GitHub Actions connects to the server with a key that can only run `deploy/cd.sh`, which pulls `main` into `~/portfolio/repo` and copies `index.html`, `img/` and `school-vault-sync/` into `~/portfolio/site`. The workflow then checks that the live page matches the commit.

- `resume.pdf` is not in this repo. It lives only in `~/portfolio/site` on the server, and deploys leave it alone.
- New top-level files need a line in `deploy/cd.sh`, or they won't be copied.
- `compose.yml` runs the file server. The shared Caddy on the `deploy_default` network handles HTTPS and proxies `sawyerpham.dev` to `portfolio:8000`. Changes to `compose.yml` are not deployed automatically.
