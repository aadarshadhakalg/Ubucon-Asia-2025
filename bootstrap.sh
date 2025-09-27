#!/bin/bash

apt update -y
apt install build-essential -y
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
. "$HOME/.cargo/env"
cargo install --locked presenterm

ln -s /vagrant/config.yaml /root/config.yaml
ln -s /vagrant/presentation.md /root/presentation.md

pro attach <REDACTED>
apt update -y
apt install ubuntu-pro-client -y
apt install landscape-client -y
landscape-config --computer-title "Ubucon" --account-name <REDACTED> --silent