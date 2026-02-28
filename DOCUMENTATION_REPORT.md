# AWS Auto-Scaling Assignment

## 1. Project Overview

This project shows the deployment of EC2 instances asVirtual Machines AWS cloud.

The objective is to create a cloud environment where infrastructure automatically scales based on CPU utilization and scheduled actions (for demo purpose) while maintaining secure access across the network. 

The project implements:

- EC2 Virtual Machine deployment using a Launch Template
- Auto Scaling Group config with CPU utilization and scheduled scaling policy
- Application Load Balancer for distributing traffic
- IAM role-based secure access
- Security Group firewall configuration

---

## 2. AWS Environment Setup

The implementation was performed using the AWS Console. The following AWS services were used:

- EC2 (Elastic Compute Cloud)
- Auto Scaling Group
- Application Load Balancer
- Target Group
- IAM (Identity and Access Management)
- Security Groups

---

## 3. VM Instance Creation on AWS

### Step 1: Create an IAM Role

An IAM Role named `EC2-AutoScaling-Role` was created and attached to EC2 instances to allow secure access to AWS services.

- Trusted Entity: EC2
- Policy Attached: AmazonSSMManagedInstanceCore

### Step 2: Create a Security Group

A Security Group named `AutoScaling-SG` was configured as a firewall for the EC2 instances.

Inbound Rules:
- HTTP (Port 80) — open to all (0.0.0.0/0) for public web access
- SSH (Port 22) — restricted to My IP only for admin access

Outbound Rules:
- All traffic allowed (kept as default)

### Step 3: Create a Launch Template

A **Launch Template** was created to allow automated and consistent instance provisioning through the Auto Scaling Group.

Config:
- AMI: Amazon Linux 2 (64-bit x86)
- Instance Type: t3.micro
- IAM Role: EC2-AutoScaling-Role
- Security Group: AutoScaling-SG
- User Data: Bootstrap script (given below)

### Step 4: User Data Script

A bootstrap script was attached to the Launch Template. It runs automatically on every new instance creation.

```bash
#!/bin/bash
# Install and start Apache
yum update -y
yum install httpd -y
systemctl start httpd
systemctl enable httpd
# Display hostname to verify load balancing and auto scaling actions
echo "Hello from Auto Scaling - Hostname: $(hostname)" > /var/www/html/index.html
```

This script installs Apache Web Server and displays the instance hostname on a webpage to verify load balancing across instances and auto scaling actions.

Quick description of the script:
1. Updates all system packages.
2. Installs and starts the Apache HTTP web server.
3. Enables Apache to run automatically on every boot.
4. Creates a simple webpage showcasing the instance hostname which is used to verify that the Load Balancer is distributing traffic across different instances during auto scaling.

---

## 4. Auto-Scaling Configuration

### Step 1: Create a Target Group

A **Target Group** named `AutoScaling-TG` was created to register EC2 instances and perform health checks before routing traffic.

Configuration:
- Target Type: Instances
- Protocol: HTTP
- Port: 80
- Health Check Path: `/`

The Target Group makes sure only healthy instances receive traffic from the Load Balancer.

### Step 2: Create an Auto Scaling Group

An **Auto Scaling Group** named `AutoScalingGroup` was created using the Launch Template.

Configuration:
- Minimum Capacity: 1
- Desired Capacity: 1
- Maximum Capacity: 3
- Multi-AZ Deployment: Enabled
- Attached Target Group: AutoScaling-TG

This ensures at least one instance is always running and the system can scale up to three instances when required.

### 4.1 Target Tracking Scaling Policy (CPU-Based)

A dynamic scaling policy was configured to automatically adjust instance count based on average CPU utilization.

Configuration:
- Metric Type: Average CPU Utilization
- Target Value: 30%

When CPU exceeds 30%, a new instance is launched/created. When it drops below 30%, an extra instance is terminated/removed.

### 4.2 Scheduled Scaling Action (Demonstration)

A scheduled action was configured to demonstrate controlled scale-out at a specific time.

Configuration:
- Desired Capacity: 2
- Trigger: Set start time

At the scheduled time, a second instance was automatically launched/created, confirming that the scaling action works correctly.

---

## 5. Application Load Balancer Configuration

An **Application Load Balancer (ALB)** was created to distribute incoming HTTP traffic across EC2 instances.

Configuration:
- Type: Internet-facing
- Protocol: HTTP (Port 80)
- Forwarding Rule: Attached to AutoScaling-TG
- Availability Zones: Multiple selected

Traffic Flow (as shown in architecture diagram):

Internet → Load Balancer → Target Group → Auto Scaling Group → EC2 Instances

Refreshing the Load Balancer DNS URL displayed different hostnames, confirming that traffic is being distributed across multiple instances during auto scaling.

---

## 6. Architecture Design

The following diagram illustrates the complete system architecture:

![AWS Auto-Scaling Architecture](./architecture.png)

### Architecture Overview

The system is built on five main components:

1. An **Application Load Balancer**, at the front, receives all incoming HTTP requests from the internet and distributes them across available EC2 instances.
2. A **Target Group**, present between the Load Balancer and the instances, continuously running health checks to ensure traffic is only sent to working EC2 instances.
3. An **Auto Scaling Group**, manages the EC2 instances dynamically. It scales out based on CPU utilization through a Target Tracking Policy, and also supports a **Scheduled Scaling Action** that creates instances at a specific time for the demo.
4. A **Security Group**, acts as a firewall on every instance, allowing public HTTP traffic on port 80 while restricting SSH access to a specific IP address only.
5. An **IAM Role**, attached to each instance to provides secure access across AWS services.

---

## 7. Testing and Validation

The deployment was validated through the following tests:

- Accessed the **Load Balancer DNS URL** in a browser — the Apache landing page was displayed successfully.
- Refreshed the page multiple times — the hostname changed with each refresh, confirming that the Load Balancer is distributing traffic across different instances.
- Monitored the **Auto Scaling Group Activity tab** — observed a new instance being launched when the scheduled action triggered.

This confirms that the auto-scaling EC2 instances working correctly end-to-end with all the configurations.

---

## 8. Conclusion

This assignment successfully shows the following -

- Provisioning of a EC2 instances(VMs) using a Launch Template with pre-defined bootstrap config.
- CPU based and scheduled Auto Scaling to increase/decrease instance capacity on demand.
- Traffic distribution across multiple instances using an Application Load Balancer.
- Secure access management using IAM Roles and Firewall configuration using Security Groups with restricted inbound rules.

The deployed infrastructure is scalable, highly available, and secure with automatic response to workload changes and strict access controls.