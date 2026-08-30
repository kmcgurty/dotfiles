#!/bin/bash

if [ "$USER" != "root" ]
then
    echo "Please run this as root or with sudo"
    exit 2
fi

apt remove -y ~nnvidia
apt install -y pop-desktop system76-driver-nvidia
flatpak update --system -y
reboot
