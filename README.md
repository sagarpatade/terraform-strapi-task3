# AWS EC2 Strapi Deployment with Terraform 🚀

This project automates the provisioning of an AWS EC2 instance configured to run **Strapi** (Headless CMS). It uses a modular Terraform structure and handles security credentials dynamically.

## 📋 Project Overview

* **Infrastructure as Code:** Fully automated provisioning using Terraform.
* **Modular Design:** Separates resources into a root configuration and a reusable `strapi-server` module.
* **Dynamic Security:** Automatically generates an SSH Key Pair (`.pem`) locally—no manual key creation in AWS Console required.
* **Environment Setup:** Pre-installs **Node.js 20 (LTS)** via User Data script, ready for Strapi.

## 📂 Project Structure

```bash
terraform-strapi-task/
├── main.tf                 # Root configuration calling the module
├── provider.tf             # AWS Provider setup
├── modules/
│   └── strapi-server/
│       ├── main.tf         # Resource definitions (EC2, Key Pair, SG)
│       ├── variables.tf    # Module inputs (AMI, Instance Type)
│       └── outputs.tf      # Module outputs (Public IP)
└── .gitignore              # Ensures sensitive keys/state are not pushed
🛠️ Prerequisites
Terraform installed.

AWS CLI configured with valid credentials.

🚀 How to Run
1. Initialize & Apply
Clone the repository and run the Terraform commands:

Bash

terraform init
terraform apply -auto-approve
Terraform will:

Create a secure Key Pair and save it as my-terraform-key.pem in your root folder.

Provision an Ubuntu EC2 instance.

Output the Public IP of the server.

2. Connect to the Server
Use the generated key file to SSH into your instance. (Wait 2-3 minutes after creation for Node.js to finish installing).

Bash

ssh -i "my-terraform-key.pem" ubuntu@<YOUR_EC2_PUBLIC_IP>
3. Install & Start Strapi
Once inside the server, run the following commands to initialize your Strapi project:

Bash

# 1. Verify Node.js is installed
node -v

# 2. Install Strapi (Select 'y' to proceed)
npx create-strapi-app@latest my-strapi-project --quickstart

# 3. Start the Strapi Development Server
cd my-strapi-project
npm run develop
4. Access Strapi
Open your browser and navigate to: http://<YOUR_EC2_PUBLIC_IP>:1337/admin

🧹 Clean Up
To avoid AWS charges, destroy the infrastructure when you are done:

Bash

terraform destroy -auto-approve
📹 Demo Video
[Link](https://www.loom.com/share/57783ada67ce49088cac988df0c6206d)