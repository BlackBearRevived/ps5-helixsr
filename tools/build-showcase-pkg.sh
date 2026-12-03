#!/usr/bin/env bash
# Copyright (C) 2026 BlackBearReloaded
# SPDX-License-Identifier: GPL-3.0-or-later
# Build and verify a package from the staged native application.
set -euo pipefail
app=${1:?expected a staged app folder}
output=${2:?expected an output .pkg path}
kit="$(cd -- "$(dirname -- "$0")/.." && pwd)/build/pkgkit-0.2.0"
python3 -m venv "$kit"
"$kit/bin/python" -m pip install --no-index --no-deps --require-hashes \
  'https://github.com/BlackBearRevived/ps5-pkgkit/releases/download/v0.2.0/ps5_pkgkit-0.2.0-py3-none-any.whl#sha256=b82cc3ca4d0fad3f55b88b6c256b4a34fab4a3ee08490b00b8c3328f1b85bcf7'
"$kit/bin/ps5-pkgkit" build "$app" -o "$output"
"$kit/bin/ps5-pkgkit" verify "$output"
(cd "$(dirname -- "$output")" && name=$(basename -- "$output") && sha256sum "$name" > "$name.sha256")
