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

### Cost trade-off: public IP instead of a NAT gateway

This is a personal lab that I pay for myself, so I keep costs to a minimum. The instance has a public IP address so that it can reach the SSM endpoints through the internet gateway without a NAT gateway. This is a deliberate workaround: the security group still allows no inbound connections. Outside a cost-constrained lab, I would place the instance in a private subnet and reach SSM through VPC endpoints or a NAT gateway.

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
