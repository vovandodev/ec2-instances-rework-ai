# Terraform Search Feature Demo

Demo of Terraform v1.14.0's new `terraform query` command and needed `.tfquery.hcl` files.

## Prerequisites

- Terraform v1.14.0-beta1+
- AWS CLI configured
- SSH public key

## Setup Steps

1. **Optional:** set `public_key` in `variables.tf` if you need SSH access.

2. **Initialize and deploy**:
   ```bash
   terraform init
   terraform apply
   ```

3. **Create demo scenario** (simulate unmanaged resources):
   ```bash
   # Remove instances from Terraform state (they stay in AWS)
   terraform state rm aws_instance.amazon_linux
   terraform state rm aws_instance.fedora
   ```

4. **Search for instances**:
   ```bash
   # Find all instances
   terraform query
   
   # Search specific instance by name fragment
   terraform query -var 'keyword=ubuntu'
   ```

5. **Generate configuration**:
   ```bash
   terraform query -var 'keyword=4d66' -generate-config-out=found.tf
   ```

6. **Clean up generated config** (experimental feature requires manual fixes):
   - Remove: `arn`, `id`, `instance_state`, `availability_zone`
   - Fix: `amd_sev_snp = ""` and conflicting attributes

## What It Creates

- 5 managed EC2 instances
- All instances use the latest approved Ubuntu 24.04 AMI
- Security group and key pair

## Key Files

- `aws.tfquery.hcl` - Search query definitions
- `aws_instance.tf` - EC2 instances

## Cleanup

```bash
terraform destroy
```
