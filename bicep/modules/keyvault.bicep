// Key Vault module — hardened.
// RBAC authorization, soft-delete (90d), optional purge protection, and a
// network default-deny option for prod.
@description('Region.')
param location string

@description('Globally-unique Key Vault name (3-24 chars).')
@minLength(3)
@maxLength(24)
param keyVaultName string

@description('Network default action: Deny (prod) or Allow (dev).')
@allowed([ 'Allow', 'Deny' ])
param networkDefaultAction string = 'Deny'

@description('Enable purge protection. TRUE recommended for prod (cannot be reversed).')
param enablePurgeProtection bool = true

@description('Tags to apply.')
param tags object

resource kv 'Microsoft.KeyVault/vaults@2023-07-01' = {
  name: keyVaultName
  location: location
  tags: tags
  properties: {
    tenantId: subscription().tenantId
    sku: {
      family: 'A'
      name: 'standard'
    }
    enableRbacAuthorization: true
    enableSoftDelete: true
    softDeleteRetentionInDays: 90
    // Purge protection is irreversible once enabled — null when disabled.
    enablePurgeProtection: enablePurgeProtection ? true : null
    publicNetworkAccess: 'Enabled'
    networkAcls: {
      defaultAction: networkDefaultAction
      bypass: 'AzureServices'
    }
  }
}

output keyVaultUri string = kv.properties.vaultUri
output keyVaultId string = kv.id
