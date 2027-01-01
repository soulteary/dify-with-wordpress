# Dify with WordPress

> Enabling various applications to be AI-enabled or used by AI. (1st/100th)

![](./preview.jpg)

- More "+AI" Cases: https://github.com/soulteary/100-apps-plus-AI

- Article: https://soulteary.com/2024/04/24/use-dify-and-moonshot-api-to-build-your-ai-workflow-make-non-ai-applications-goto-ai.html


## Fresh installation

Use a current Docker Compose v2 or newer with `include` support. Run
`sh prepare.sh` in a clean checkout. The script downloads the Docker files
from [Dify 1.21.1](https://github.com/langgenius/dify/tree/1.21.1/docker),
verifies the commit, creates an example environment if needed and validates
the combined configuration. It does not start services.

Review `.dify/docker/.env`, set your own secrets and confirm the host ports
before starting containers. Keep credentials outside version control.
The examples expose Dify on port 8082 and WordPress on port 8083.
WordPress uses the 7.2.0 SQLite API image. The PHP sample uses the internal
Dify gateway by default. Set `DIFY_COMPLETION_URL` in the PHP environment
if your gateway lives elsewhere. The older standalone nginx.conf is no
longer used by the included Dify stack.

## Upgrade

The new Compose setup is for fresh examples. Dify 0.6 and 1.x use different
service layouts and data directories. Back up both applications, including
their databases, vector storage and uploads, and follow Dify's migration
guides before moving existing data. Never start this example on old volumes
as a substitute for a migration.

## Credits

- https://github.com/langgenius/dify
- https://github.com/soulteary/docker-wp-api
