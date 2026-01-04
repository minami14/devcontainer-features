#!/bin/sh
set -e

echo "Installing Wails CLI..."
go install github.com/wailsapp/wails/v2/cmd/wails@latest
rm -rf /go/pkg

echo "Installing system dependencies..."
apt update
apt install -y \
  libwebkit2gtk-4.0-dev \
  libgtk-3-dev \
  nsis

apt clean
rm -rf /var/lib/apt/lists/*
