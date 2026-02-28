#!/bin/bash
# Install and start Apache
yum update -y
yum install httpd -y
systemctl start httpd
systemctl enable httpd
# Display hostname to verify load balancing and auto scaling actions
echo "Hello from Auto Scaling - Hostname: $(hostname)" > /var/www/html/index.html
