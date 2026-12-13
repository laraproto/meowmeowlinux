#!/bin/bash

# Reload system daemon
systemctl daemon-reload
# Reload user daemons
systemctl reload user@*.service
# Reload sysctl
/usr/lib/systemd/systemd-sysctl
# Rebuild journal catalog
journalctl --update-catalog
