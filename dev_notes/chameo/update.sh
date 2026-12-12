#!/usr/bin/env bash
# Update the Characterisation Methodology Ontology (CHAMEO) in generated/.
set -euo pipefail

REPO=emmo-repo/domain-characterisation-methodology

cd "$(dirname "$0")"
mkdir -p generated
cd generated

echo "1. Find the latest release"
TAG=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" | python3 -I -c 'import json, sys; print(json.load(sys.stdin)["tag_name"])')
echo "   $TAG"

echo "2. Download chameo.ttl"
curl -fsSL -o chameo.ttl "https://raw.githubusercontent.com/$REPO/$TAG/chameo.ttl"

echo "3. Write SHA256SUMS"
sha256sum chameo.ttl > SHA256SUMS

echo "4. Write INFO.md"
TAG=$TAG python3 -I - > INFO.md <<'PY'
import os
import re

with open("chameo.ttl") as f:
    ttl = f.read()

version = re.search(r'owl:versionInfo "(.*?)"', ttl).group(1)
license = re.search(r'dcterms:license "(.*?)"', ttl).group(1)
imports = re.findall(r"<(.*?)>", re.search(r"owl:imports(.*?);", ttl, re.S).group(1))

print("# Downloaded files")
print()
print(f"- `chameo.ttl`: release {os.environ['TAG']}, version {version}.")
print(f"- Imports (not downloaded): {', '.join(imports)}.")
print(f"- License: {license}")
print("- Checksums: `SHA256SUMS`.")
PY
