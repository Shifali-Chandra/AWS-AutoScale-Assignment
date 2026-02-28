# AWS-AutoScale-Assignment
Scalable EC2 Deployment with Auto Scaling & Security on AWS

## What This Project Does
In this, we deployed a scalable and secure cloud infrastructure on AWS. 
Auto Scaling is demonstrated using a Scheduled Scaling Action that automatically increases the number of running EC2 instances at a set time, with traffic distributed by an Application Load Balancer.

##  AWS resources used
- **Instance** — Amazon Linux, t3.micro
- **Auto Scaling Group** — Minimum 1, Maximum 3 instances
- **Scaling Policy** — Auto Scaling Policy triggered at CPU > 30% or scheduled scaling action
- **Load Balancer** — Application Load Balancer on HTTP port 80
- **IAM Role** — EC2-AutoScaling-Role for secure AWS service access
- **Security Group** — HTTP open to all, SSH restricted to My IP only

## Files
- **userdata.sh** — EC2 bootstrap script run on instance launch
- **DOCUMENTATION_REPORT.md** — Full step-by-step implementation details
