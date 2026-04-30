#!/bin/bash

set -e

SERVICE_NAME="dummy"
SCRIPT_PATH="/usr/local/bin/dummy.sh"
SERVICE_PATH="/etc/systemd/system/${SERVICE_NAME}.service"
LOG_FILE="/var/log/dummy-service.log"

echo "🚀 Setting up dummy service..."

# 1. Create dummy script
echo "📄 Creating dummy script..."
sudo tee $SCRIPT_PATH > /dev/null <<EOF
#!/bin/bash

while true; do
  echo "Dummy service is running..." >> $LOG_FILE
  sleep 10
done
EOF

# 2. Make script executable
echo "🔐 Setting permissions..."
sudo chmod +x $SCRIPT_PATH

# 3. Create systemd service
echo "⚙️ Creating systemd service..."
sudo tee $SERVICE_PATH > /dev/null <<EOF
[Unit]
Description=Dummy Background Service
After=network.target

[Service]
ExecStart=$SCRIPT_PATH
Restart=always
User=root

[Install]
WantedBy=multi-user.target
EOF

# 4. Reload systemd
echo "🔄 Reloading systemd..."
sudo systemctl daemon-reexec
sudo systemctl daemon-reload

# 5. Start service
echo "▶️ Starting service..."
sudo systemctl start $SERVICE_NAME

# 6. Enable service on boot
echo "🔁 Enabling service..."
sudo systemctl enable $SERVICE_NAME

# 7. Status check
echo "📊 Service status:"
sudo systemctl status $SERVICE_NAME --no-pager

echo "✅ Setup complete!"
echo "📜 Check logs using: sudo journalctl -u $SERVICE_NAME -f"
echo "📂 Or: tail -f $LOG_FILE"