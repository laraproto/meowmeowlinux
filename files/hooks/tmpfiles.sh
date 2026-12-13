#!/bin/bash

sudo systemd-tmpfiles --create --prefix /etc
sudo systemd-tmpfiles --create --prefix /var
