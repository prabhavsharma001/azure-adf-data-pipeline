{
  "name": "AzureBlobStorageLinkedService",
  "type": "Microsoft.DataFactory/factories/linkedservices",
  "properties": {
    "type": "AzureBlobStorage",
    "description": "Linked Service connecting ADF to Azure Blob Storage (Sales Data Container)",
    "typeProperties": {
      "connectionString": {
        "type": "AzureKeyVaultSecret",
        "store": {
          "referenceName": "AzureKeyVaultLinkedService",
          "type": "LinkedServiceReference"
        },
        "secretName": "StorageConnectionString"
      }
    },
    "annotations": [
      "AzureBlob",
      "SalesPipeline"
    ]
  },
  "_comment": {
    "note": "Replace connectionString with your actual storage account connection string during deployment.",
    "example_connectionString": "DefaultEndpointsProtocol=https;AccountName=adfprojectstorage2024;AccountKey=<YOUR_KEY>;EndpointSuffix=core.windows.net",
    "alternative_auth": "For production, use Managed Identity instead of connection string for better security.",
    "managed_identity_config": {
      "type": "AzureBlobStorage",
      "typeProperties": {
        "serviceEndpoint": "https://adfprojectstorage2024.blob.core.windows.net/",
        "accountKind": "StorageV2",
        "credential": {
          "referenceName": "ADF_ManagedIdentity",
          "type": "CredentialReference"
        }
      }
    }
  }
}
