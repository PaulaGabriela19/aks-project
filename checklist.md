# AKS Project Checklist

## Environment used

The project was developed from the following environment:

- Windows Subsystem for Linux 2 (WSL2)
- Ubuntu 22.04.3 LTS
- Azure CLI 2.88.0
- Terraform 1.15.8
- kubectl 1.36.2
- Git
- GitHub CLI

All Azure, Terraform, Kubernetes, SSH and Git commands were executed from Ubuntu in WSL2.

---

## 01. Configure the environment — 1 point

- [x] Azure CLI installed
- [x] Terraform installed
- [x] kubectl installed
- [x] Git installed
- [x] Azure login completed
- [x] Azure subscription verified
- [x] Azure region selected

### Selected region

```text
Central US
```

### Verification commands

```bash
az version
terraform version
kubectl version --client
git --version
az account show --output table
```

---

## 02. Granting permissions — 1 point

- [x] Service principal created
- [x] Contributor role assigned
- [x] Permissions limited to the project resource group
- [x] Terraform credentials loaded through environment variables
- [x] Credentials excluded from GitHub

### Service principal

```text
sp-aks-terraform-project
```

### Role

```text
Contributor
```

### Scope

```text
/subscriptions/<subscription-id>/resourceGroups/rg-aks-terraform-project
```

### Terraform environment variables

```text
ARM_CLIENT_ID
ARM_CLIENT_SECRET
ARM_TENANT_ID
ARM_SUBSCRIPTION_ID
```

No credential values were committed to the repository.

---

## 03. Create Azure resource group — 1 point

- [x] Resource group created
- [x] Resource group created in Central US
- [x] Existing resource group imported into Terraform state
- [x] Resource group managed through Terraform

### Resource group

```text
rg-aks-terraform-project
```

### Terraform resource

```hcl
azurerm_resource_group.main
```

### Import command

```bash
terraform import \
  azurerm_resource_group.main \
  "/subscriptions/<subscription-id>/resourceGroups/rg-aks-terraform-project"
```

---

## 04. Create Azure storage account — optional

- [ ] Not implemented

A local Terraform state file was sufficient for this academic project.

The following Terraform state files are excluded from GitHub because they may contain sensitive information:

```text
terraform.tfstate
terraform.tfstate.backup
```

---

## 05. Create SSH keys — 1.5 points

- [x] RSA 4096-bit SSH key pair created
- [x] Public key configured in the AKS Linux profile
- [x] Private key excluded from GitHub
- [x] SSH directory excluded through `.gitignore`

### Command

```bash
ssh-keygen -t rsa -b 4096 -f .ssh/aks_node_key
```

### Files generated

```text
.ssh/aks_node_key
.ssh/aks_node_key.pub
```

---

## 06. Terraform script — 1.5 points

- [x] AzureRM provider configured
- [x] Automatic resource provider registration disabled
- [x] `azurerm_resource_group` defined
- [x] `azurerm_kubernetes_cluster` defined
- [x] System-assigned managed identity enabled
- [x] One-node system pool configured
- [x] SSH public key configured
- [x] Free AKS control-plane tier selected
- [x] `kube_admin_config` output included
- [x] Sensitive Terraform output protected

### AKS configuration

```text
Cluster name: aks-terraform-project
Node count: 1
VM size: Standard_D4s_v7
Region: Central US
SKU tier: Free
```

### Main Terraform files

```text
main.tf
variables.tf
outputs.tf
terraform.tfvars
```

The real `terraform.tfvars` file is excluded from GitHub.

---

## 07. Run Terraform — 2 points

- [x] `terraform fmt`
- [x] `terraform init`
- [x] `terraform validate`
- [x] Existing resource group imported
- [x] `terraform plan`
- [x] Saved Terraform plan generated
- [x] `terraform apply`
- [x] AKS cluster created successfully
- [x] Cluster credentials retrieved
- [x] Kubernetes node verified

### Terraform commands

```bash
terraform fmt
terraform init
terraform validate
terraform plan -out="aks.tfplan"
terraform apply "aks.tfplan"
```

### Cluster credentials

```bash
az aks get-credentials \
  --resource-group rg-aks-terraform-project \
  --name aks-terraform-project \
  --overwrite-existing
```

### Node verification

```bash
kubectl get nodes
```

### Verification result

```text
Node status: Ready
Kubernetes version: v1.35.5
```

---

## 08. Deploy an application to AKS — 2 points

- [x] Nginx Deployment created
- [x] Two replicas configured
- [x] Both pods started successfully
- [x] LoadBalancer Service created
- [x] External IP assigned
- [x] Application tested through HTTP
- [x] Nginx welcome page returned successfully

### Deployment command

```bash
kubectl apply -f deployment.yaml
```

### Verification commands

```bash
kubectl get deployments
kubectl get pods
kubectl get services
kubectl get all
```

### Deployment result

```text
Deployment replicas: 2/2
Pods: Running
Service type: LoadBalancer
HTTP response: Welcome to nginx!
```

The public IP is not stored permanently in this document because it is created dynamically and is removed when the infrastructure is destroyed.

---

## Repository security verification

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

The repository includes only infrastructure code, Kubernetes configuration and project documentation.

---

## Cleanup

AKS nodes and load balancer resources consume Azure credit while running.

After collecting the required evidence, the infrastructure must be removed with:

```bash
terraform destroy
```

The command removes the AKS cluster and the resource group managed by Terraform.

---

## GitHub repository

```text
https://github.com/PaulaGabriela19/aks-project
```
