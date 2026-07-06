// =====================================================================
// Secure Baseline — reusable starter template
// Deploys a resource group with: a VNet + workload subnet + NSG,
// a hardened Storage Account, and an RBAC Key Vault.
//
// Production-leaning defaults. Drive per-environment differences with the
// parameter files in ./parameters (dev.parameters.json, prod.parameters.json).
//
// Deploy (subscription scope):
//   az deployment sub create \
//     --location <region> \
//     --template-file main.bicep \
//     --parameters @parameters/prod.parameters.json
// =====================================================================
targetScope = 'subscription'

@description('Short lowercase workload/project prefix (3-8 chars).')
@minLength(3)
@maxLength(8)
param namePrefix string

@description('Deployment environment.')
@allowed([ 'dev', 'test', 'prod' ])
param environment string

@description('Azure region.')
param location string = 'eastus'

@description('Storage replication SKU. LRS for dev; GRS/ZRS for prod resilience.')
@allowed([ 'Standard_LRS', 'Standard_ZRS', 'Standard_GRS' ])
param storageReplication string = 'Standard_LRS'

@description('Storage/Key Vault network default action. Use Deny (+ private endpoints) for prod.')
@allowed([ 'Allow', 'Deny' ])
param networkDefaultAction string = 'Deny'

@description('Allow storage shared-key (account key) auth. False forces Azure AD (recommended).')
param allowSharedKey bool = false

@description('Enable Key Vault purge protection. Strongly recommended TRUE for prod (irreversible).')
param enablePurgeProtection bool = true

@description('Owner tag — team or person accountable for these resources.')
param owner string

@description('Cost center tag for chargeback.')
param costCenter string = 'unassigned'

// Deterministic-but-unique suffix so globally-scoped names don't collide.
var suffix = substring(uniqueString(subscription().id, namePrefix, environment), 0, 5)
var rgName = '${namePrefix}-${environment}-rg'

var tags = {
  environment: environment
  workload: namePrefix
  managedBy: 'bicep'
  owner: owner
  costCenter: costCenter
}

resource rg 'Microsoft.Resources/resourceGroups@2023-07-01' = {
  name: rgName
  location: location
  tags: tags
}

module network 'modules/network.bicep' = {
  name: 'network-deploy'
  scope: rg
  params: {
    location: location
    namePrefix: '${namePrefix}-${environment}'
    tags: tags
  }
}

module storage 'modules/storage.bicep' = {
  name: 'storage-deploy'
  scope: rg
  params: {
    location: location
    storageName: toLower('${namePrefix}${environment}${suffix}sa')
    replication: storageReplication
    networkDefaultAction: networkDefaultAction
    allowSharedKey: allowSharedKey
    tags: tags
  }
}

module keyvault 'modules/keyvault.bicep' = {
  name: 'keyvault-deploy'
  scope: rg
  params: {
    location: location
    keyVaultName: toLower('${namePrefix}-${environment}-${suffix}-kv')
    networkDefaultAction: networkDefaultAction
    enablePurgeProtection: enablePurgeProtection
    tags: tags
  }
}

output resourceGroupName string = rg.name
output vnetId string = network.outputs.vnetId
output storageAccountName string = storage.outputs.storageAccountName
output keyVaultUri string = keyvault.outputs.keyVaultUri
