#!/usr/bin/env bash
# Update the Chemical Methods Ontology (CHMO) in generated/.
set -euo pipefail

OWL_URL=https://github.com/rsc-ontology/rsc-cmo/releases/latest/download/chmo.owl

cd "$(dirname "$0")"
mkdir -p generated
cd generated

echo "1. Download chmo.owl"
curl -fsSL -o chmo.owl "$OWL_URL"

echo "2. Write SHA256SUMS"
sha256sum chmo.owl > SHA256SUMS

echo "3. Write INFO.md"
python3 -I - > INFO.md <<'PY'
import re

with open("chmo.owl") as f:
    owl = f.read()

version = re.search(r"<owl:versionInfo>(.*?)<", owl).group(1)
license = re.search(r'<dcterms:license rdf:resource="(.*?)"', owl).group(1)
classes = owl.count("<owl:Class rdf:about=")

print("# Downloaded files")
print()
print(f"- `chmo.owl`: release {version}.")
print(f"- Classes: {classes}.")
print(f"- License: {license}")
print("- Checksums: `SHA256SUMS`.")
PY
