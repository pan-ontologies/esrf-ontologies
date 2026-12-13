#!/usr/bin/env bash
# Update the IUPAC Gold Book files in generated/.
set -euo pipefail

TERMS_URL=https://goldbook.iupac.org/terms/index/all/json/download
# Same file via the persistent URL: https://w3id.org/biopragmatics/resources/goldbook/goldbook.owl
OWL_URL=https://raw.githubusercontent.com/biopragmatics/obo-db-ingest/main/export/goldbook/goldbook.owl

cd "$(dirname "$0")"
mkdir -p generated
cd generated

echo "1. Download this link with a browser and save it as $PWD/goldbook_terms.json:"
echo "   $TERMS_URL"
if [ ! -f goldbook_terms.json ]; then
    echo "   goldbook_terms.json is missing. Run this script again after the download."
    exit 1
fi
echo "   Not downloaded again: using the existing goldbook_terms.json of $(date -r goldbook_terms.json +%Y-%m-%d)."
echo "   To refresh it, delete it and run this script again."

echo "2. Download goldbook.owl"
curl -fsSL -o goldbook.owl "$OWL_URL"

echo "3. Write SHA256SUMS"
sha256sum goldbook_terms.json goldbook.owl > SHA256SUMS

echo "4. Write INFO.md"
python3 -I - > INFO.md <<'PY'
import collections
import json
import re

with open("goldbook_terms.json") as f:
    terms = json.load(f)["terms"]
with open("goldbook.owl") as f:
    converted_by = re.search(r"auto-generated-by>(.*?)<", f.read()).group(1)

count_per_status = collections.Counter(term["status"] for term in terms["list"].values())
counts = ", ".join(f"{count} {status}" for status, count in count_per_status.items())

print("# Downloaded files")
print()
print(f"- `goldbook_terms.json`: downloaded from IUPAC on {terms['accessed']}.")
print(f"- Terms: {counts}.")
print(f"- `goldbook.owl`: converted by {converted_by}.")
print(f"- License: {terms['license']}")
print(f"- Commercial use: {terms['collection']}")
print("- Checksums: `SHA256SUMS`.")
PY
