---

# Terraform – Store `terraform.tfstate` in an S3 Backend

This repository demonstrates how to configure Terraform to store and back up the `terraform.tfstate` file in an **AWS S3 bucket**.  
Using a remote backend ensures your state file is secure, versioned, and accessible for team-based workflows.

---

## 📌 Overview

- Stores Terraform state (`terraform.tfstate`) in an S3 bucket  
- Backend configuration is defined in `providers.tf`  
- **You must update three values before running Terraform:**
  - **AWS Region**
  - **S3 Bucket Name**
  - **Key (path/name of the state file in S3)**

---

## 🔧 Required Changes (providers.tf)

Update the following values in your `providers.tf` file:

### 1. **Region**
```hcl
region = "us-east-1"
```

### 2. **S3 Bucket Name**
```hcl
bucket = "your-s3-bucket-name"
```

### 3. **Key (state file path)**
```hcl
key = "path/to/terraform.tfstate"
```

These three values must be updated to match your environment.

---

## 🗂 Example Backend Block

```hcl
terraform {
  backend "s3" {
    bucket = "your-s3-bucket-name"
    key    = "path/to/terraform.tfstate"
    region = "us-east-1"
  }
}
```

---

## ▶️ How to Run Terraform

```bash
terraform validate
terraform plan
terraform apply
```

---

