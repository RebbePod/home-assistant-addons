#!/usr/bin/env bash
set -e
apt-get update && apt-get install -y build-essential git libi2c-dev libsysfs-dev pkg-config
git clone https://github.com/3murt/mpbfan.git /tmp/mpbfan-src
cd /tmp/mpbfan-src
make
make install
