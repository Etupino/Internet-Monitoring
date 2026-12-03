#!/bin/bash

INTERNET_LOG_FILE="/var/log/internet_activity.log"
APACHE_LOG_FILE="/var/log/apache_install.log"
INTERFACE_NAME="enp0s3"  

# Function to check internet connectivity
check_internet_connectivity() {
    ping -c 1 google.com > /dev/null 2>&1
    return $?
}

# Function to install Apache
install_apache() {
    echo "Installing Apache Web Server and its dependencies"
    sudo pacman -Sy --noconfirm apache &>> "$APACHE_LOG_FILE"

    # Enable and start Apache
    sudo systemctl enable httpd &>> "$APACHE_LOG_FILE"
    sudo systemctl start httpd &>> "$APACHE_LOG_FILE"

    # Wait for Apache to start (you can customize this delay based on your system)
    sleep 5

    # Check if Apache is running
    if systemctl is-active --quiet httpd; then
        echo "Apache Web Server installation completed" >> "$APACHE_LOG_FILE"
    else
        echo "Apache installation failed" >> "$APACHE_LOG_FILE"
    fi
}

# Main execution
while true; do
    # Check internet connectivity
    if check_internet_connectivity; then
        echo "$(date '+%Y-%m-%d %H:%M:%S'): Internet is available" >> "$INTERNET_LOG_FILE"
        install_apache
    else
        echo "$(date '+%Y-%m-%d %H:%M:%S'): Internet is not available" >> "$INTERNET_LOG_FILE"
    fi

    # Wait for 60 seconds before checking internet activity again
    sleep 60
done

# Re-enable the network interface if needed
 sudo ip link set dev $INTERFACE_NAME up
