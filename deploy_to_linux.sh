#!/bin/bash

# Deployment script for Dictionary project to Linux system
# Target: /root/shared-nvme/users/sde2025/s076/github/cpp/

TARGET_DIR="/root/shared-nvme/users/sde2025/s076/github/cpp/dictionary"
CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Deploying Dictionary project to $TARGET_DIR"

# Create target directory
sudo mkdir -p "$(dirname "$TARGET_DIR")"

# Copy project files
echo "Copying project files..."
sudo cp -r "$CURRENT_DIR" "$TARGET_DIR" 2>/dev/null || {
    echo "Note: If copying fails, you may need to copy files manually"
    echo "Source: $CURRENT_DIR"
    echo "Target: $TARGET_DIR"
}

# Set permissions
sudo chown -R root:root "$TARGET_DIR"
sudo chmod -R 755 "$TARGET_DIR"

echo "Deployment completed!"
echo "To build the project, run:"
echo "  cd $TARGET_DIR"
echo "  cmake -S . -B build"
echo "  cmake --build build"

