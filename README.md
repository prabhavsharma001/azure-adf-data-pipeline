{
  "name": "SourceCSVDataset",
  "type": "Microsoft.DataFactory/factories/datasets",
  "properties": {
    "description": "Source dataset pointing to sales_data.csv in Blob Storage (input container)",
    "linkedServiceName": {
      "referenceName": "AzureBlobStorageLinkedService",
      "type": "LinkedServiceReference"
    },
    "type": "DelimitedText",
    "typeProperties": {
      "location": {
        "type": "AzureBlobStorageLocation",
        "container": "salesdata",
        "folderPath": "input",
        "fileName": "sales_data.csv"
      },
      "columnDelimiter": ",",
      "rowDelimiter": "\n",
      "escapeChar": "\\",
      "firstRowAsHeader": true,
      "quoteChar": "\""
    },
    "schema": [
      { "name": "OrderID", "type": "String" },
      { "name": "CustomerName", "type": "String" },
      { "name": "Product", "type": "String" },
      { "name": "Category", "type": "String" },
      { "name": "Quantity", "type": "String" },
      { "name": "UnitPrice", "type": "String" },
      { "name": "TotalAmount", "type": "String" },
      { "name": "OrderDate", "type": "String" },
      { "name": "Region", "type": "String" },
      { "name": "Status", "type": "String" }
    ],
    "annotations": [
      "Source",
      "CSV",
      "SalesData"
    ]
  }
}
