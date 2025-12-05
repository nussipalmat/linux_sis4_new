#!/bin/bash

if [ $# -ne 3 ]; then
  echo "Arguments: <image_name> <tag> <service_name>"
  exit 1
fi

IMAGE=$1
TAG=$2
SERVICE=$3

echo "Creating systemd service: $SERVICE.service"

SERVICE_FILE="/etc/systemd/system/$SERVICE.service"

sudo bash -c "cat > $SERVICE_FILE" <<EOF
[Unit]
Description=Docker Container $SERVICE
After=network.target docker.service
Requires=docker.service

[Service]
Restart=always
ExecStart=/usr/bin/docker run --rm --name $SERVICE -p 8000:8000 $IMAGE:$TAG
ExecStop=/usr/bin/docker stop $SERVICE

[Install]
WantedBy=multi-user.target
EOF

echo "Reloading systemd..."
sudo systemctl daemon-reload

echo "Enabling service..."
sudo systemctl enable $SERVICE

echo "Starting service..."
sudo systemctl start $SERVICE

echo "Service $SERVICE is up!"
