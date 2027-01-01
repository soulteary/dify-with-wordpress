#!/bin/sh
set -eu
cd "$(dirname "$0")"
revision=08a0c35ed107b59bcab589e9bef4e2e77f081825
if [ ! -e .dify ]; then
    git clone --branch 1.21.1 --filter=blob:none --sparse --depth 1 https://github.com/langgenius/dify.git .dify
    git -C .dify sparse-checkout set docker
fi
test "$(git -C .dify rev-parse HEAD)" = "$revision" || {
    echo "Unexpected Dify revision. Keep existing files and review the upgrade notes." >&2
    exit 1
}
test -s .dify/docker/docker-compose.yaml
if [ ! -e .dify/docker/.env ]; then
    cp .dify/docker/.env.example .dify/docker/.env
fi
docker compose config --quiet
