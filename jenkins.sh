#!/bin/bash

set -e

echo "----------------------------------------"
echo " Installing Jenkins on Ubuntu "
echo "----------------------------------------"

# Update system
echo "[1/6] Updating system..."
sudo apt update -y
sudo apt upgrade -y

# Install Java (Jenkins requires Java 17)
echo "[2/6] Installing Java (OpenJDK 17)..."
sudo apt install -y openjdk-17-jdk

# Add Jenkins repository key
echo "[3/6] Adding Jenkins GPG Key..."
curl -fsSL https://pkg.jenkins.io/debian/jenkins.io-2023.key | sudo tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null

# Add Jenkins repository
echo "[4/6] Adding Jenkins repository..."
echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update packages
echo "[5/6] Updating package list..."
sudo apt update -y

# Install Jenkins
echo "[6/6] Installing Jenkins..."
sudo apt install -y jenkins

# Enable and start Jenkins
echo "Enabling Jenkins service..."
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Print Jenkins status & initial admin password
echo "----------------------------------------"
echo " Jenkins Installed Successfully! "
echo "----------------------------------------"
echo "Status:"
sudo systemctl status jenkins

echo
echo "👉 Jenkins will run on: http://your_server_ip:8080"
echo "👉 Initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
echo
