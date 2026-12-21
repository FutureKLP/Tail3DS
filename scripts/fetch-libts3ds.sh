#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
dest=third_party/libts3ds
revision=dd700edda8298c13e0bb01f4a112f08fdc268e31
if [[ ! -e "$dest" ]]; then
  git clone --no-checkout https://github.com/cadl/libts3ds.git "$dest"
fi
test "$(git -C "$dest" remote get-url origin)" = https://github.com/cadl/libts3ds.git
test -z "$(git -C "$dest" status --porcelain --untracked-files=no)" || { echo "Dependency has local changes" >&2; exit 1; }
git -C "$dest" fetch origin "$revision"
git -C "$dest" checkout --detach "$revision"
git -C "$dest" submodule update --init --recursive
test "$(git -C "$dest" rev-parse HEAD)" = "$revision"
