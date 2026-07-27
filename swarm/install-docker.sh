#!/usr/bin/env bash
set -e

apt-get update
apt-get install -y docker.io

systemctl enable docker
systemctl start docker
usermod -aG docker vagrant

docker --version