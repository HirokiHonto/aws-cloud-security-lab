# AWS Cloud Security Lab

A small, security-focused AWS environment defined with Terraform. It runs one EC2 instance that is administered through AWS Systems Manager (SSM), with no SSH access.

## What it creates

All resources are in `us-east-1`:

- A VPC (`10.0.0.0/16`) with one subnet (`10.0.16.0/24`), an internet gateway and a route table
- A security group with no inbound rules and outbound HTTPS (TCP 443) only
- An IAM role and instance profile with the `AmazonSSMManagedInstanceCore` managed policy
- A `t3.micro` instance running Amazon Linux 2023

## Security choices

| Control | Implementation |
|---|---|
| No SSH or other inbound access | The security group defines no inbound rules |
| Administration through SSM | Instance profile with the SSM core policy |
| IMDSv2 required | `http_tokens = "required"`, hop limit 1 |
| Encryption at rest | Encrypted `gp3` root volume |

The instance has a public IP address so that it can reach the SSM endpoints through the internet gateway. Inbound connections are not allowed by the security group. A private alternative would be to remove the public IP and use VPC endpoints or a NAT gateway.

## Usage

You need Terraform 1.2 or later, AWS credentials with permission to create these resources, and the AWS CLI with the Session Manager plugin to open a shell.

```bash
terraform init
terraform plan
terraform apply
```

Connect to the instance, using its ID from the EC2 console:

```bash
aws ssm start-session --target <instance-id> --region us-east-1
```

Remove everything when you are done, to avoid ongoing charges:

```bash
terraform destroy
```
