#!/bin/bash

echo "Starting system maintenance (requires sudo privileges)..."

# 1. Update package lists
echo -e "\n--- Step 1: Updating package lists ---"
sudo apt update

# 2. Upgrade installed packages
echo -e "\n--- Step 2: Upgrading packages ---"
sudo apt upgrade -y

# 3. Remove dependencies that are no longer required
echo -e "\n--- Step 3: Removing unused dependencies ---"
sudo apt autoremove -y

# 4. Clean up the local repository of downloaded package files
echo -e "\n--- Step 4: Cleaning package cache ---"
sudo apt clean

echo -e "\nSystem maintenance complete."
