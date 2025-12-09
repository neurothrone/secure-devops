# SecureDevOps

## Setup

```shell
export rgName="rg-secure-devops"
export location="swedencentral"

# Create resource group
az group create \
  --name $rgName \
  --location $location

# Initial deployment
az deployment group create \
  --resource-group $rgName \
  --template-file infra/main.bicep \
  --confirm-with-what-if \
  --debug
```
