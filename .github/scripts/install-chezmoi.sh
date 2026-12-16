#!/usr/bin/env bash
# Installs a pinned chezmoi and verifies it against the published checksum.

set -euo pipefail

version="2.75.0"
case "$(uname -m)" in
  x86_64)
    arch="amd64"
    sha256="b98d9f3b398399417924a8f999b36a3bad6f970d0758897f7299abf437e18f84"
    ;;
  aarch64 | arm64)
    arch="arm64"
    sha256="e591b245c90a553ca7c5cdf124db4f91fecce93a7e1d8ebdb7bc9cca07143133"
    ;;
  *)
    echo "Unsupported architecture: $(uname -m)" >&2
    exit 1
    ;;
esac

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL -o "$tmp/chezmoi.tar.gz" \
  "https://github.com/twpayne/chezmoi/releases/download/v${version}/chezmoi_${version}_linux_${arch}.tar.gz"
echo "$sha256  $tmp/chezmoi.tar.gz" | sha256sum --check --quiet -
sudo tar -xzf "$tmp/chezmoi.tar.gz" -C /usr/local/bin chezmoi
chezmoi --version
