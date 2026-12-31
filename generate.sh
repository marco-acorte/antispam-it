#!/bin/bash

# print a separator for clarity
echo "[INFO] -----------------------------" >&2
echo "[INFO] Starting antispam-it generation process..." >&2

# sync source from git
# sync with remote repository
git pull

# calculate version based on current datetime .example: 2021.01.01.01.01.01
version=$(date +"%Y.%m.%d.%H.%M.%S")
# echo "Version: $version"

# generate header.txt
./generate-header.sh > header.txt

# prepare a temporary file for antispam-it content
tmpfile=$(mktemp)
echo "[INFO] Temporary file created at $tmpfile" >&2

#if not exist antispam-domains-whitelist.txt
if [ ! -f antispam-domains-whitelist.txt ]; then
    touch antispam-domains-whitelist.txt
fi

# make a backup of antispam-domains.txt before filtering
cp antispam-domains.txt antispam-domains.txt.bak

# calculate the row count of antispam-domains.txt
row_count=$(wc -l < antispam-domains.txt)
echo "[INFO] Total rows in antispam-domains.txt: $row_count" >&2

# create a temporary file for antispam-domains-whitelist.txt skipping comments
grep -v -E '^\s*#' antispam-domains-whitelist.txt > antispam-domains-whitelist-clean.txt

# calculate the row count of antispam-domains-whitelist.txt skipping comments
whitelist_row_count=$(grep -v -E '^\s*#' antispam-domains-whitelist-clean.txt | wc -l)
echo "[INFO] Total rows in antispam-domains-whitelist.txt: $whitelist_row_count" >&2

echo "[INFO] Filtering antispam-domains.txt against the whitelist..." >&2
# echoing the filtered rows count
filtered_row_count=$(grep -v -F -f antispam-domains-whitelist-clean.txt antispam-domains.txt | wc -l)
echo "[INFO] Total rows filtered: $filtered_row_count" >&2

# copy all lines from antispam-domains.txt (skippiing comments) into the temporary file skipping the ones in the whitelist
grep -v -E '^\s*#' antispam-domains.txt | grep -v -F -f antispam-domains-whitelist-clean.txt >> "$tmpfile"

# combine header.txt and the filtered antispam-domains into the temporary file
cat header.txt "$tmpfile" > "$tmpfile".combined
mv "$tmpfile".combined "$tmpfile"

after_filter_row_count=$(wc -l < "$tmpfile")

# replace antispam-domains.txt with the filtered content
mv "$tmpfile" antispam-domains.txt
echo "[INFO] antispam-domains.txt has been updated with filtered content." >&2
echo "[INFO] Total rows in the updated antispam-domains.txt: $after_filter_row_count" >&2

#generate antispam-it.txt as a combination of header.txt and filtered antispam-domains.txt
echo "[INFO] Generating antispam-it.txt..." >&2
cat header.txt antispam-domains.txt > antispam-it.txt

echo "[INFO] Generating spamassassin blocklist..." >&2
./generate-spamassasin-blocklist.sh > spamassassin-blocklist.txt

echo "[INFO] Generating outlook blocklist..." >&2
./generate-outlook-blocklist.sh > outlook-blocklist.txt

#generate antispam-it.hosts as elaborated version of antispam-it.txt
echo "[INFO] Generating antispam-it.hosts..." >&2
./generate-hosts.sh > antispam-it.hosts

#generate antispam-it.csv as elaborated version of antispam-it.txt
echo "[INFO] Generating antispam-it.csv..." >&2
./generate-csv.sh > antispam-it.csv

#generate antispam-it.json as elaborated version of antispam-it.txt
echo "[INFO] Generating antispam-it.json..." >&2
./generate-json.sh > antispam-it.json

#generate antispam-it.sieve as elaborated version of antispam-domains.txt
echo "[INFO] Generating antispam-it.sieve..." >&2
./generate-sieve.sh > antispam-it.sieve

# generate ip-to-ban.txt as elaborated version of ip-to-ban-sources.txt
./import-ip-blocklists.sh --url-file ip-to-ban-sources.txt --whitelist ip-to-ban-whitelist.txt --output ip-to-ban.txt --merge-existing

# restore backup of antispam-domains.txt 
mv antispam-domains.txt.bak antispam-domains.txt
# echo "[INFO] Restored backup of antispam-domains.txt." >&2

# remove a temporary file for antispam-domains-whitelist.txt skipping comments
rm -f antispam-domains-whitelist-clean.txt

# commit and push to github all the changes
# git add .
# git commit -m "Update blocklists ver. $version"
# git push
