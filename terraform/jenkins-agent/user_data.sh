#!/bin/bash

set -e

dnf -y update 

dnf install -y java-21-amazon-corretto
dnf install -y openssh-server


systemctl enable sshd
systemctl start sshd
systemctl is-active sshd
