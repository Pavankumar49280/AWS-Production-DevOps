#!/bin/bash

set -e

dnf -y update 

dnf install -y java-21-amazon-corretto

systemctl enable sshd
systemctl start sshd
systemctl is-active sshd
