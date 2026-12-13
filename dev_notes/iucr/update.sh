#!/usr/bin/env bash
# Update the IUCr Online Dictionary of Crystallography export in generated/.
set -euo pipefail

# Export of all pages in the main namespace (500 pages at most).
EXPORT_URL="https://dictionary.iucr.org/api.php?action=query&generator=allpages&gaplimit=max&export&exportnowrap"

cd "$(dirname "$0")"
mkdir -p generated
cd generated

echo "1. Download this link with a browser and save it as $PWD/iucr_dictionary.xml:"
echo "   $EXPORT_URL"
if [ ! -f iucr_dictionary.xml ]; then
    echo "   iucr_dictionary.xml is missing. Run this script again after the download."
    exit 1
fi
echo "   Not downloaded again: using the existing iucr_dictionary.xml of $(date -r iucr_dictionary.xml +%Y-%m-%d)."
echo "   To refresh it, delete it and run this script again."

echo "2. Write SHA256SUMS"
sha256sum iucr_dictionary.xml > SHA256SUMS

echo "3. Write INFO.md"
python3 -I - > INFO.md <<'PY'
import datetime
import os
import xml.etree.ElementTree as ET

root = ET.parse("iucr_dictionary.xml").getroot()
ns = {"mw": root.tag[1:].split("}")[0]}
pages = root.findall("mw:page", ns)
redirects = sum(page.find("mw:redirect", ns) is not None for page in pages)
last_edit = max(page.find("mw:revision/mw:timestamp", ns).text for page in pages)
downloaded = datetime.datetime.fromtimestamp(os.path.getmtime("iucr_dictionary.xml"), datetime.timezone.utc)

print("# Downloaded files")
print()
print(f"- `iucr_dictionary.xml`: downloaded on {downloaded:%Y-%m-%d}.")
print(f"- Pages: {len(pages) - redirects} articles, {redirects} redirects.")
print(f"- Last edit: {last_edit}.")
print(f"- Generator: {root.find('mw:siteinfo/mw:generator', ns).text}.")
print("- Checksums: `SHA256SUMS`.")
PY

if [ "$(grep -c '<page>' iucr_dictionary.xml)" -ge 500 ]; then
    echo "Warning: the export has 500 pages, the maximum of one export. Pages are missing."
fi
