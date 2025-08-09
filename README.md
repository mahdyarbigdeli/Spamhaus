# Spamhaus DROP List Automation for MikroTik

## 📌 Overview
This project automates the process of downloading the [Spamhaus DROP list](https://www.spamhaus.org/drop/drop.txt), converting it into a MikroTik-compatible `.rsc` script, and uploading it to an FTP server.  
The MikroTik router then fetches the file daily, imports the IP addresses into an **address list**, and applies firewall filter rules to block traffic to/from these malicious ranges.

---

## ⚙️ Features
- **Daily Automation**: Runs every day at **23:30 Tehran Time** via cron job.
- **List Fetching**: Downloads the latest Spamhaus DROP list.
- **Conversion**: Converts the list into MikroTik `.rsc` format.
- **FTP Upload**: Sends the `.rsc` file to a configured FTP server.
- **MikroTik Import**: MikroTik automatically downloads and imports the address list daily.
- **Firewall Rules**: Blocks malicious IP ranges using MikroTik firewall filters.

---

## 📂 Project Structure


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
git clone https://github.com/<your-username>/<repo-name>.git
cd <repo-name>
