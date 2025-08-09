#!/bin/bash

# === CONFIG ===
SPAMHAUS_URL="https://www.spamhaus.org/drop/drop.txt"
RSC_FILE="spamhaus-drop.rsc"
FTP_HOST="YOUR_FTP_SERVER"
FTP_USER="FTP_USER"
FTP_PASS="FTP_PASS"

# === Step 1: Download the Spamhaus DROP list ===
echo "[+] Downloading Spamhaus DROP list..."
curl -s "$SPAMHAUS_URL" -o drop.txt

if [ ! -s drop.txt ]; then
  echo "[!] Failed to download or empty file"
  exit 1
fi

# === Step 2: Convert to MikroTik .rsc format (without comment) ===
echo "[+] Converting to MikroTik .rsc format..."
echo "# MikroTik Spamhaus DROP list" > "$RSC_FILE"

while IFS= read -r line; do
  # Skip comments and empty lines
  if [[ "$line" == \;* ]] || [[ -z "$line" ]]; then
    continue
  fi

  # Get only the IP block before the semicolon
  ip_block=$(echo "$line" | cut -d';' -f1 | xargs)
  echo "/ip firewall address-list add list=spamhaus-drop address=${ip_block}" >> "$RSC_FILE"
done < drop.txt

# === Step 3: Upload via FTP ===
echo "[+] Uploading to FTP..."
curl -T "$RSC_FILE" "ftp://${FTP_HOST}/" --user "${FTP_USER}:${FTP_PASS}"

if [ $? -eq 0 ]; then
  echo "[+] Upload successful!"
else
  echo "[!] FTP upload failed!"
fi

# === Cleanup ===
rm -f drop.txt
