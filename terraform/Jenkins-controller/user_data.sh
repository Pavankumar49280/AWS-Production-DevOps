#!/bin/bash

set -e

dnf update -y

dnf install -y wget fontconfig java-21-amazon-corretto 


wget -O /etc/yum.repos.d/jenkins.repo \
  https://pkg.jenkins.io/rpm-stable/jenkins.repo


rpm --import https://pkg.jenkins.io/rpm-stable/jenkins.io-2026.key

dnf install jenkins -y

systemctl enable jenkins

systemctl start jenkins

systemctl is-enabled jenkins
systemctl is-active jenkins