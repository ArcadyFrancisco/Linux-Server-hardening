# Linux Server Firewall & Hardening Scripts

Automated Bash scripts designed to configure basic firewall rules (`iptables`) and apply essential security hardening on newly deployed Linux servers (Ubuntu/Debian).

## 🚀 Features

* **Default-Deny Firewall Policy:** Automatically drops all unsolicited incoming and forwarded traffic while allowing outbound connections.
* **Stateful Packet Inspection:** Permits established and related connections to prevent breaking active sessions.
* **Essential Service Access:** Opens standard ports for SSH (`22`), HTTP (`80`), and HTTPS (`443`).
* **Root Privilege Check:** Ensures the script is executed with proper administrative permissions before making system changes.

## 📋 Prerequisites

* **Operating System:** Ubuntu 20.04 / 22.04 LTS or Debian 11 / 12
* **Permissions:** `root` or `sudo` privileges
* **Packages:** `iptables` installed on the system

## 🛠️ Installation & Usage

1. **Clone the repository:**
   ```bash
git clone https://github.com/ArcadyFrancisco/linux-server-hardening.git
   ```

2. **Navigate to the scripts directory:**
   ```bash
   cd linux-server-hardening/scripts
   ```

3. **Make the script executable:**
   ```bash
   chmod +x setup_firewall.sh
   ```

4. **Run the script with root privileges:**
   ```bash
   sudo ./setup_firewall.sh
   ```

## 📁 Repository Structure

```text
linux-server-hardening/
├── README.md                 # Project documentation
├── scripts/
│   └── setup_firewall.sh     # Main iptables configuration script
└── LICENSE                   # MIT License
```

## ⚠️ Security Disclaimer

These scripts modify core network filtering rules. If you are connected via a custom SSH port (other than port `22`), update the script before running it to avoid locking yourself out of the server. Always test in a virtual machine or staging environment before deploying to production.

## 👤 Author
**Arcady Francisco**
* GitHub: https://github.com/ArcadyFrancisco/
* Twitter (X): (https://x.com/ArcadyFran)
