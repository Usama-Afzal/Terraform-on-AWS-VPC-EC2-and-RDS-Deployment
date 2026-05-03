# Terraform on AWS: VPC, EC2, and RDS Deployment

## Project Overview

This project demonstrates how to use **Terraform** to provision AWS infrastructure in a consistent and repeatable way.  
Instead of manually creating resources through the AWS Console, the infrastructure is defined as code using **Terraform HCL**.

The project provisions:

- **VPC**
- **Public and Private Subnets**
- **Internet Gateway**
- **Route Table and Associations**
- **Security Groups**
- **EC2 Instance**
- **RDS MySQL Instance**

This project helped me understand the fundamentals of **Infrastructure as Code (IaC)** while deploying a realistic AWS environment.

---

## Objectives

- Learn the basics of Terraform
- Understand how Terraform manages AWS resources
- Provision a custom VPC and subnet architecture
- Deploy an EC2 instance in a public subnet
- Deploy an RDS instance in private subnets
- Use variables and outputs for reusable infrastructure
- Practice the full Terraform workflow:
  - `init`
  - `validate`
  - `plan`
  - `apply`
  - `output`
  - `destroy`

---

## Tools & Services Used

- **Terraform**
- **AWS**
- **VPC**
- **EC2**
- **RDS (MySQL)**
- **Internet Gateway**
- **Route Tables**
- **Security Groups**

---

## Project Structure

```bash
.
├── main.tf
├── output.tf
├── provider.tf
├── README.md
├── screenshots/
│   ├── applied.png
│   ├── apply.png
│   ├── ec2-instance.png
│   ├── init.png
│   ├── plan-1.png
│   ├── plan-2.png
│   ├── rds-insance.png
│   ├── security-group-1.png
│   ├── security-group-2.png
│   ├── subnets.png
│   ├── terraform-destroy.png
│   ├── terraform-output.png
│   ├── validate.png
│   └── vpc-dashboard.png
├── terraform.tfvars
└── variable.tf
```

---

## Architecture

This Terraform project provisions the following AWS architecture:

- A custom VPC
- Two public subnets
- Two private subnets
- An Internet Gateway attached to the VPC
- A public route table associated with public subnets
- An EC2 instance placed in a public subnet
- An RDS MySQL database deployed in private subnets
- Security groups to control access between EC2 and RDS

### Architecture Diagram

```mermaid
flowchart TD
    A[VPC] --> B[Public Subnet 1]
    A --> C[Public Subnet 2]
    A --> D[Private Subnet 1]
    A --> E[Private Subnet 2]

    A --> F[Internet Gateway]
    F --> G[Public Route Table]
    G --> B
    G --> C

    B --> H[EC2 Instance]
    D --> I[RDS MySQL]
    E --> I

    J[EC2 Security Group] --> H
    K[RDS Security Group] --> I
    H -->|MySQL Access| I
```

### Why This Architecture?

*   **Why use a VPC?**
    A VPC (Virtual Private Cloud) gives full control over networking in AWS. It allows us to isolate and organize resources properly.
*   **Why use public and private subnets?**
    Public subnets are for resources that may need internet access, such as EC2. Private subnets are for backend resources like databases that should not be directly exposed to the internet.
*   **Why place EC2 in a public subnet?**
    The EC2 instance can be accessed for administration or used as an application server.
*   **Why place RDS in private subnets?**
    Databases should remain protected from direct public access. This is a security best practice.
*   **Why use security groups?**
    Security groups act as virtual firewalls:
    - **EC2 security group** allows SSH/HTTP access.
    - **RDS security group** allows MySQL access only from the EC2 instance.

---

## Terraform Concepts Learned

1.  **Provider:** The provider block defines which cloud platform Terraform should use.
2.  **Resources:** Resources are the actual AWS components Terraform creates (VPC, Subnet, EC2, RDS).
3.  **Variables:** Variables make Terraform code flexible and reusable by avoiding hardcoded values.
4.  **Outputs:** Outputs display useful values after deployment, such as the EC2 public IP or RDS endpoint.
5.  **State:** Terraform tracks infrastructure using a state file, which maps configuration to real AWS resources.
6.  **Dependency Management:** Terraform automatically understands resource dependencies based on references (e.g., a subnet depends on a VPC).

---

## Files Explanation

- **`provider.tf`**: Defines Terraform version requirements and AWS provider configuration.
- **`variable.tf`**: Contains input variables (AWS region, VPC CIDR, subnet CIDRs, DB credentials, instance type).
- **`main.tf`**: Contains the main infrastructure resources (VPC, subnets, IGW, route tables, security groups, EC2, RDS).
- **`output.tf`**: Displays useful output values after infrastructure deployment.
- **`terraform.tfvars`**: Provides actual values for input variables such as DB passwords.

---

## Terraform Workflow Followed

### 1. Initialize Terraform
```bash
terraform init
```
This downloads the AWS provider and prepares the working directory.

![Terraform Init](screenshots/init.png)

### 2. Validate Configuration
```bash
terraform validate
```
This checks Terraform syntax and configuration correctness.

![Terraform Validate](screenshots/validate.png)

### 3. Review Execution Plan
```bash
terraform plan
```
This shows what Terraform intends to create before making any changes.

![Terraform Plan 1](screenshots/plan-1.png)
![Terraform Plan 2](screenshots/plan-2.png)

### 4. Apply the Configuration
```bash
terraform apply
```
Terraform creates the AWS resources defined in the `.tf` files.

![Terraform Apply Prompt](screenshots/apply.png)
![Terraform Apply Complete](screenshots/applied.png)

### 5. Check Output Values
```bash
terraform output
```
Outputs provide deployment details such as VPC ID, EC2 public IP, and RDS endpoint.

![Terraform Output](screenshots/terraform-output.png)

### 6. Destroy the Infrastructure
```bash
terraform destroy
```
This removes all provisioned resources to avoid unnecessary cost.

![Terraform Destroy](screenshots/terraform-destroy.png)

---

## AWS Resource Verification

After applying the Terraform configuration, I verified the resources in the AWS Console.

### VPC Created
![VPC Dashboard](screenshots/vpc-dashboard.png)

### Subnets Created
![Subnets](screenshots/subnets.png)

### Security Groups
![Security Group 1](screenshots/security-group-1.png)
![Security Group 2](screenshots/security-group-2.png)

### EC2 Instance Running
![EC2 Instance](screenshots/ec2-instance.png)

### RDS Instance Available
![RDS Instance](screenshots/rds-insance.png)

---

## Key Learnings

Through this project, I learned:
- How Terraform simplifies AWS infrastructure provisioning.
- The difference between public and private subnets and their security implications.
- How to use Terraform variables and outputs for reusability and visibility.
- How Terraform automatically handles resource dependencies.
- The importance of `terraform plan` for risk management and `terraform destroy` for cost control.

---

## Security Considerations

This project introduced several key security practices:
- RDS is placed in private subnets and is not publicly accessible.
- Network access to RDS is strictly controlled via Security Groups.
- **Note:** For production, secrets should be managed using services like AWS Secrets Manager rather than plain text variables.

### Improvements for Production
- Use **AWS Secrets Manager** for sensitive data.
- Store Terraform state remotely in **S3 with DynamoDB locking**.
- Modularize the architecture for better maintainability.
- Restrict SSH access to specific trusted IP ranges.
- Add a **NAT Gateway** for private subnet outbound connectivity.
- Implement **Auto Scaling** and an **Application Load Balancer**.

---

## Challenges Faced

As a beginner, the primary challenges included:
- Understanding how Terraform references resources across different files.
- Visualizing how AWS networking components (IGW, Route Tables, Subnets) connect.
- Learning the requirement for RDS Subnet Groups to span multiple Availability Zones.

---

## Future Enhancements

In future versions, I plan to incorporate:
- NAT Gateway and Private Routing.
- Application Load Balancer (ALB).
- Auto Scaling Groups (ASG).
- Remote S3 Backend.
- Modularized Terraform code.
- IAM Roles and Policies.
- CI/CD pipelines for automated infrastructure deployment.

---

## Conclusion

This project provided hands-on experience with Infrastructure as Code on AWS, building a functional and secure environment while reinforcing core DevOps and Cloud Engineering principles.

## Cleanup

To avoid unnecessary AWS charges, ensure you destroy the infrastructure when finished:

```bash
terraform destroy
```
