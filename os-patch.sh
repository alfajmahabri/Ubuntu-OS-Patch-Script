#!/bin/bash

echo "===== Pre-Patch Checks ====="

cat /etc/os-release
uname -r

echo "===== Available Updates ====="

sudo apt update
apt list --upgradable

echo "===== Applying Patches ====="

sudo apt upgrade -y

echo "===== Reboot Required? ====="

if [ -f /var/run/reboot-required ]; then
    echo "Reboot required"
    sudo reboot
else
    echo "No reboot required"
fi
