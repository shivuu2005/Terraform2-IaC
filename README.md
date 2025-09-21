# Terraform Modular Project - EC2, S3, VPC, RDS

## 📌 Overview
This project provisions AWS infrastructure using **Terraform Modules**. It follows a **modular approach**, making the code reusable, clean, and easy to maintain.

We are creating the following resources:
- **VPC** (Custom Virtual Private Cloud)
- **EC2** (Virtual Machine instance)
- **S3** (Storage Bucket)
- **RDS** (Relational Database Service)

---

## 📂 Project Directory Structure
```
Terraform-Project2/
│-- main.tf              # Root configuration file
│-- variables.tf         # Input variables
│-- outputs.tf           # Output values
│-- provider.tf          # AWS provider configuration
│-- terraform.tfvars     # Variable values
│
└───modules/
    ├── vpc/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── ec2/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    ├── s3/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    │
    └── rds/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

---

## ⚙️ How It Works (Workflow)
```mermaid
graph TD
    A[Terraform Init] --> B[Terraform Plan]
    B --> C[Terraform Apply]
    C --> D[VPC Created]
    D --> E[EC2 Launched]
    D --> F[S3 Bucket Created]
    D --> G[RDS Instance Created]
    E --> H[Outputs Generated]
    F --> H
    G --> H
    H[Infrastructure Ready]
```

---

## 📖 Explanation of Modules

| Module | Resource Created | Purpose |
|--------|-----------------|----------|
| **VPC** | `aws_vpc`, `aws_subnet`, `aws_internet_gateway`, `aws_route_table` | Provides isolated network environment |
| **EC2** | `aws_instance` | Launches a virtual machine in the VPC |
| **S3** | `aws_s3_bucket` | Stores files, backups, logs |
| **RDS** | `aws_db_instance` | Creates a managed relational database |

---

## 🛠️ Terraform Commands Used

| Command | Purpose |
|----------|----------|
| `terraform init` | Initializes Terraform and downloads providers & modules |
| `terraform plan` | Shows execution plan (what Terraform will create/update/destroy) |
| `terraform apply` | Provisions the infrastructure on AWS |
| `terraform destroy` | Destroys the created infrastructure |

---

## ⚡ Fixes for Errors You Faced

1. **S3 Bucket Warning**
   - `acl` argument is deprecated.
   - ✅ Use resource `aws_s3_bucket_acl` instead of `acl` inside `aws_s3_bucket`.

2. **RDS Error**
   - `name` argument is not valid for `aws_db_instance`.
   - ✅ Use `db_name` instead of `name`.

Example:
```hcl
resource "aws_db_instance" "default" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  db_name              = var.db_name   # ✅ Correct argument
  username             = var.db_username
  password             = var.db_password
  skip_final_snapshot  = true
}
```

---

## 📤 Outputs Example
After `terraform apply`, you will get outputs like:

```bash
vpc_id = vpc-0abcd1234
subnet_id = subnet-0xyz9876
ec2_public_ip = 13.235.xxx.xxx
s3_bucket_name = terraform-project2-bucket
rds_endpoint = terraformdb.xxxxxxx.ap-south-1.rds.amazonaws.com
```

---

## ✅ Best Practices
- Always use **terraform.tfvars** for sensitive data (passwords, keys).
- Never commit `.terraform/` or `.terraform.lock.hcl` without need.
- Use **remote backend (S3 + DynamoDB)** for production state management.
- Run `terraform fmt` to format your code.

---

## 🚀 Next Steps
- Add **security groups** for EC2 and RDS.
- Use **remote backend** for storing state in S3.
- Integrate Terraform with **CI/CD pipelines**.

---

👨‍💻 Author: *Shivam Malviya*  
📅 Date: 2025-09-19