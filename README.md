# 🏗️ AWS Network Load Balancer using Terraform

This project demonstrates how to use **Terraform** to automate the deployment of an AWS **Network Load Balancer (NLB)** that distributes traffic between two EC2 instances.

---

## 🚀 Project Overview

This setup creates:
- A **VPC**, Subnets, Internet Gateway, and Route Tables  
- Two **EC2 instances** running a simple web server (Apache)  
- A **Network Load Balancer** distributing traffic to both EC2 instances  
- **Target groups and listeners** for traffic routing  
- **Outputs** showing the NLB DNS name

---

## 🧰 Tools & Technologies

- **Terraform**  
- **AWS EC2, VPC, NLB**  
- **Ubuntu / Amazon Linux AMI**  
- **Git & GitHub**  

---

## 📁 Project Structure

├── main.tf # Provider configuration
├── vpc.tf # Networking setup
├── ec2.tf # EC2 instances configuration
├── lb.tf # Load Balancer, Target Group & Listener
├── outputs.tf # Output variables (like DNS name)
├── .gitignore # Ignored Terraform cache & state files
└── README.md # Project documentation


---

## ⚙️ How to Deploy

1. Initialize Terraform  
   
   terraform init

2. Validate the configuration

terraform validate


3.Plan the infrastructure

terraform plan

4.Apply changes

terraform apply -auto-approve

5.Get the Load Balancer DNS name

terraform output

6.Copy the DNS name into your browser to see the web server output.



🧹 Cleanup

When done, destroy all AWS resources to avoid charges:

terraform destroy -auto-approve


👩‍💻 Author

Chandana Pargi
Cloud Computing Enthusiast | Google Cloud & AWS Learner
📧 chandanapargi98@gmail.com
🔗 www.linkedin.com/in/chandanapargi


⭐ If you like this project, consider giving it a star on GitHub!

