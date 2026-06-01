# Automated Minecraft Server Deployment on AWS EC2

## Background

This project provisions and configures a Minecraft server on AWS EC2 without manually using the AWS Management Console or manually SSHing into the instance during the final demo.

The pipeline uses:

- **Terraform** to create AWS infrastructure
- **Ansible** to configure the EC2 instance
- **systemd** to keep the Minecraft server running across reboots
- **Bash scripts** to make the workflow repeatable
- **nmap** to verify that the Minecraft server is reachable on TCP port `25565`

## Architecture

```text
Local machine
   |
   | ./scripts/setup.sh
   v
Check required tools and AWS credentials
   |
   | ./scripts/provision.sh
   v
Terraform creates EC2, security group, SSH key, and public IP
   |
   | ./scripts/configure.sh
   v
Ansible installs Java, downloads Minecraft, accepts EULA, and creates systemd service
   |
   | ./scripts/verify.sh
   v
nmap checks TCP port 25565 and prints the Minecraft server address
```

## Requirements

Install the following tools before running the project:

- Git
- AWS CLI
- Terraform `>= 1.5.0`
- Ansible
- nmap
- curl

You also need AWS credentials. If using AWS Academy Learner Lab, start the lab and copy the CLI credentials into your local AWS credentials file or export them as environment variables.

## AWS Credentials

Verify that your AWS credentials work before provisioning:

```bash
aws sts get-caller-identity
```

If that command fails, Terraform will not be able to create resources.

## Configure SSH Access

Terraform needs a CIDR block for SSH access so Ansible can configure the instance. Find your public IP:

```bash
curl https://checkip.amazonaws.com
```

Then create `terraform/terraform.tfvars` from the example file:

```bash
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
```

Edit `terraform/terraform.tfvars`:

```hcl
ssh_cidr = "YOUR_PUBLIC_IP/32"
```

For example:

```hcl
ssh_cidr = "203.0.113.10/32"
```

## Repository Structure

```text
.
├── README.md
├── terraform/
│   ├── providers.tf
│   ├── variables.tf
│   ├── main.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── ansible/
│   ├── minecraft.yml
│   └── templates/
│       ├── minecraft.service.j2
│       └── server.properties.j2
└── scripts/
    ├── setup.sh
    ├── provision.sh
    ├── configure.sh
    ├── verify.sh
    └── destroy.sh
```

## How to Run

### 1. Check local setup

```bash
./scripts/setup.sh
```

This checks for required tools and confirms that AWS credentials are available.

### 2. Provision AWS infrastructure

```bash
./scripts/provision.sh
```

This runs Terraform and creates:

- an EC2 instance
- a security group
- an SSH key pair for Ansible
- a public IP address

It also generates:

- `minecraft-key.pem`
- `ansible/inventory.ini`
- `ansible/public_ip.txt`

These generated files are ignored by Git.

### 3. Configure the Minecraft server

```bash
./scripts/configure.sh
```

This runs Ansible against the EC2 instance. Ansible installs Java, downloads the latest Minecraft server `.jar`, accepts the EULA, writes `server.properties`, creates a `systemd` service, and starts the server.

### 4. Verify the server

```bash
./scripts/verify.sh
```

This runs:

```bash
nmap -sV -Pn -p T:25565 <instance_public_ip>
```

If the server is reachable, nmap should show port `25565/tcp` as open.

## Connect to the Minecraft Server

After running `./scripts/verify.sh`, use the printed server address in the Minecraft client:

```text
<public-ip>:25565
```

For example:

```text
203.0.113.10:25565
```

## Destroy Resources

When finished, destroy the AWS resources to avoid charges:

```bash
./scripts/destroy.sh
```

This runs `terraform destroy` and removes generated local files.

## Troubleshooting

### AWS credentials are not found

Run:

```bash
aws sts get-caller-identity
```

If it fails, reload your AWS Academy Learner Lab credentials or configure the AWS CLI again.

### Ansible cannot connect

Check that:

- `terraform/terraform.tfvars` has your current public IP with `/32`
- the EC2 instance is running
- `minecraft-key.pem` exists
- your network is not blocking outbound SSH

### Minecraft port is not open

Run:

```bash
./scripts/configure.sh
./scripts/verify.sh
```

If it still fails, check whether the instance type has enough memory. The default `t2.micro` is inexpensive but limited.

### Java version errors

The Ansible playbook installs `openjdk-21-jre-headless` because modern Minecraft server versions require a newer Java runtime.

## Sources

- Terraform AWS Provider Documentation: https://registry.terraform.io/providers/hashicorp/aws/latest/docs
- Terraform TLS Provider Documentation: https://registry.terraform.io/providers/hashicorp/tls/latest/docs
- Ansible Documentation: https://docs.ansible.com/
- AWS CLI Documentation: https://docs.aws.amazon.com/cli/
- Minecraft Server Download Metadata: https://piston-meta.mojang.com/mc/game/version_manifest_v2.json
- GitHub Markdown Guide: https://docs.github.com/en/get-started/writing-on-github
