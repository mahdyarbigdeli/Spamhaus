# Spamhaus DROP List Automation for MikroTik

## 📌 Overview
This project automates the process of downloading the [Spamhaus DROP list](https://www.spamhaus.org/drop/drop.txt), converting it into a MikroTik-compatible `.rsc` script, and uploading it to an FTP server.  
Your MikroTik router then fetches the file daily, imports the IP addresses into an **address list**, and applies firewall filter rules to block traffic to/from these malicious ranges.

---

## ⚙️ Features
- **Daily Automation**: Runs every day at **23:30 Tehran Time** via cron job.
- **List Fetching**: Downloads the latest Spamhaus DROP list.
- **Conversion**: Converts the list into MikroTik `.rsc` format (without comments).
- **FTP Upload**: Sends the `.rsc` file to a configured FTP server.
- **MikroTik Import**: MikroTik automatically downloads and imports the address list daily.
- **Firewall Rules**: Blocks malicious IP ranges using MikroTik firewall filters.

---

## 📂 Project Structure
```
.
├── spamhaus_update.sh   # Main Bash script
└── README.md            # Project documentation
```

---

## 🚀 How It Works

1. **Script Execution**
   - Cron runs `spamhaus_update.sh` daily at `23:30`.
   
2. **Download Spamhaus DROP List**
   - Fetches the latest list from:
     ```
     https://www.spamhaus.org/drop/drop.txt
     ```

3. **Convert to MikroTik Format**
   - Each entry is converted to:
     ```
     /ip firewall address-list add list=spamhaus-drop address=<IP>
     ```

4. **FTP Upload**
   - Uploads the `.rsc` file to the specified FTP server.

5. **MikroTik Import**
   - MikroTik fetches and imports the `.rsc` file into the `spamhaus-drop` address list.

6. **Firewall Blocking**
   - Pre-configured MikroTik firewall rules drop all packets to/from these IPs.

---

## 🛠️ Installation & Setup

### 1. Clone the Repository
```bash
git clone https://github.com/mahdyarbigdeli/Spamhaus.git
cd Spamhaus
```

### 2. Configure the Script
Edit `spamhaus_update.sh` and update:
```bash
FTP_HOST="your.ftp.server"
FTP_USER="your_ftp_username"
FTP_PASS="your_ftp_password"
```
> **Note:** For better security, you can store these values as environment variables instead of hardcoding them.

### 3. Make the Script Executable
```bash
chmod +x spamhaus_update.sh
```

### 4. Test the Script
```bash
./spamhaus_update.sh
```
Check your FTP server to confirm the `.rsc` file has been uploaded.

### 5. Schedule via Cron
Open the crontab editor:
```bash
crontab -e
```
Add the following line to run the script every day at 23:30:
```
30 23 * * * /full/path/to/spamhaus_update.sh >> /var/log/spamhaus_update.log 2>&1
```
Save and exit. The script will now run daily at the set time.

---

## 📜 MikroTik Configuration

### 1. Fetch the File Automatically
In MikroTik Scheduler:
```shell
/tool fetch url="ftp://<FTP_USER>:<FTP_PASS>@<FTP_HOST>/spamhaus-drop.rsc" mode=ftp
/import file-name=spamhaus-drop.rsc
```

### 2. Firewall Rules
Example rules to block all traffic to/from the DROP list:
```shell
/ip firewall filter add chain=forward src-address-list=spamhaus-drop action=drop comment="Block outbound to Spamhaus DROP"
/ip firewall filter add chain=forward dst-address-list=spamhaus-drop action=drop comment="Block inbound from Spamhaus DROP"
```

---

## 📅 Automation Flow
```
23:30 → Bash script runs → Downloads DROP list → Converts to .rsc → Uploads to FTP
        ↓                                     ↓
MikroTik fetch + import  ←──── firewall rules ── drop IPs
```

---

## 📄 License
This project is released under the MIT License.  
See [LICENSE](LICENSE) for details.

---

## 🤝 Contributing
Pull requests and issues are welcome for improvements or additional features.

---

## 📧 Contact
If you have questions or suggestions, please open an issue in this repository.
