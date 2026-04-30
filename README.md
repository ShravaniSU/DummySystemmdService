# 🛠️ Dummy Systemd Service (Automated Setup)

🔗 Project URL: https://roadmap.sh/projects/dummy-systemd-service

---

## 📌 Overview

This project demonstrates how to automate the creation and management of a custom **systemd service** using a single shell script.

Instead of manually creating files and configuring services, everything is handled through an automation script:
👉 `setup_dummy_service.sh`

---

## ▶️ How to Use

```bash
# Create file
nano setup_dummy_service.sh

# Make executable
chmod +x setup_dummy_service.sh

# Run script
./setup_dummy_service.sh
```

---

## ⚙️ What This Script Does

* Creates a background script that runs indefinitely
* Logs output every 10 seconds
* Sets up a systemd service
* Enables auto-start on boot
* Configures auto-restart on failure
* Starts the service immediately

---

## 📜 Logs

```bash
# System logs
sudo journalctl -u dummy -f

# Custom log file
tail -f /var/log/dummy-service.log
```

---

## 🧠 Key Takeaway

This project shows how to fully automate service setup using shell scripting + systemd — a core skill for DevOps and backend engineering.

---

✨ Clean, automated, and production-style setup.
