// Storage module — hardened.
// Security posture: TLS1_2, HTTPS-only, no public blob access, Azure AD auth
// (shared-key off by default), and a network default-deny option for prod.
@description('Region.')
param location string

@description('Globally-unique storage account name (3-24 lowercase alphanumerics).')
@minLength(3)
@maxLength(24)
param storageName string

@description('Replication SKU.')
param replication string = 'Standard_LRS'

@description('Network default action: Deny (prod) or Allow (dev).')
@allowed([ 'Allow', 'Deny' ])
param networkDefaultAction string = 'Deny'

@description('Allow shared-key (account key) auth. False forces Azure AD (recommended).')
param allowSharedKey bool = false

@description('Tags to apply.')
param tags object

resource storage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: location
  tags: tags
  sku: {
    name: replication
  }
  kind: 'StorageV2'
  properties: {
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
    allowSharedKeyAccess: allowSharedKey
    publicNetworkAccess: 'Enabled'
    networkAcls: {
      defaultAction: networkDefaultAction
      bypass: 'AzureServices'
    }
    encryption: {
      keySource: 'Microsoft.Storage'
      services: {
        blob: {
          enabled: true
        }
        file: {
          enabled: true
        }
      }
    }
  }
}

output storageAccountName string = storage.name
output storageAccountId string = storage.id
