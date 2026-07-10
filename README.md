# Azure AKS Cluster with Terraform

This project provisions an Azure Kubernetes Service cluster using Terraform and deploys a sample Nginx application exposed through a public LoadBalancer service.

## Project objective

The objective of this project is to demonstrate a complete Infrastructure as Code workflow in Azure:

1. Configure the local environment.
2. Authenticate with Azure.
3. Create a resource group.
4. Create a least-privilege service principal.
5. Generate SSH keys.
6. Provision an AKS cluster with Terraform.
7. Connect to the cluster with kubectl.
8. Deploy an Nginx application.
9. Expose the application through a public IP.
10. Remove the infrastructure after use.

## Environment

The project was developed using:

- Windows Subsystem for Linux 2
- Ubuntu 22.04.3 LTS
- Azure CLI 2.88.0
- Terraform 1.15.8
- kubectl 1.36.2
- Git
- GitHub CLI

All Azure, Terraform, Kubernetes, SSH and Git commands were executed from Ubuntu in WSL2.

## Architecture

```text
Internet
   |
Azure Public IP
   |
Azure Load Balancer
   |
Kubernetes Service
   |
Nginx Deployment
   |
AKS Node Pool
```

## Azure resources

The deployment creates or manages the following Azure resources:

- Resource group
- Azure Kubernetes Service cluster
- System node pool
- Managed identity
- Virtual machine scale set
- Virtual network resources
- Azure Load Balancer
- Public IP address

## AKS configuration

```text
Cluster name: aks-terraform-project
Resource group: rg-aks-terraform-project
Region: Central US
Node count: 1
VM size: Standard_D4s_v7
AKS SKU tier: Free
```

## Repository structure

```text
.
├── .gitignore
├── .terraform.lock.hcl
├── README.md
├── checklist.md
├── deployment.yaml
├── main.tf
├── outputs.tf
└── variables.tf
```

## Prerequisites

The following tools are required:

- Azure CLI
- Terraform
- kubectl
- Git
- GitHub CLI
- SSH client
- Active Azure subscription

## Azure authentication

Azure CLI authentication was completed with:

```bash
az login --use-device-code
```

Terraform authenticates with Azure through environment variables:

```text
ARM_CLIENT_ID
ARM_CLIENT_SECRET
ARM_TENANT_ID
ARM_SUBSCRIPTION_ID
```

The service principal was assigned the Contributor role only at the project resource group scope.

No credentials are stored in this repository.

## Resource provider registration

The Terraform service principal does not have subscription-level permissions to register Azure resource providers.

Automatic provider registration was therefore disabled in the AzureRM provider:

```hcl
resource_provider_registrations = "none"
```

The required Azure resource providers were registered separately through Azure CLI.

## Terraform workflow

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Generate and save the execution plan:

```bash
terraform plan -out="aks.tfplan"
```

Apply the saved plan:

```bash
terraform apply "aks.tfplan"
```

## Connecting to AKS

Retrieve the cluster credentials:

```bash
az aks get-credentials \
  --resource-group rg-aks-terraform-project \
  --name aks-terraform-project \
  --overwrite-existing
```

Verify the node:

```bash
kubectl get nodes
```

Expected result:

```text
STATUS: Ready
```

## Deploying the application

Deploy the Nginx application:

```bash
kubectl apply -f deployment.yaml
```

Verify the Kubernetes resources:

```bash
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get all
```

The manifest creates:

- One Nginx Deployment
- Two Nginx replicas
- One LoadBalancer Service
- One public IP address

## Application verification

Get the external IP:

```bash
kubectl get service nginx-demo-service
```

Test the application:

```bash
curl http://<external-ip>
```

Expected response:

```text
Welcome to nginx!
```

The public IP is dynamic and is not stored permanently in this repository.

## Security considerations

The following files and directories are excluded from GitHub:

```text
.terraform/
terraform.tfstate
terraform.tfstate.backup
terraform.tfvars
aks.tfplan
.ssh/
.kube/
.env
```

Additional controls:

- The SSH private key is never committed.
- Terraform state files are excluded because they may contain sensitive data.
- The Terraform administrative kubeconfig output is marked as sensitive.
- The service principal follows the principle of least privilege.
- Azure credentials are loaded only through environment variables.

## Cleanup

AKS nodes and networking resources consume Azure credit while running.

Destroy the infrastructure after collecting the required evidence:

```bash
terraform destroy
```

This command removes the AKS cluster and the resource group managed by Terraform.

## Project checklist

The detailed grading checklist is available in:

```text
checklist.md
```

## Repository

```text
https://github.com/PaulaGabriela19/aks-project
```
