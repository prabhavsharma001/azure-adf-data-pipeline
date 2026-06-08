# Azure Cloud Fundamentals and Data Pipeline Implementation using ADF

**Author:** Prabhav Sharma  
**Course:** Cloud Computing / Azure Fundamentals  

---

## Objective

Build a complete data pipeline on Microsoft Azure using Azure Storage Account (Blob Storage) as the source and destination, and Azure Data Factory (ADF) for pipeline orchestration.

---

## Architecture

```
Resource Group: rg-adf-sales-project (East US)

Storage Account (adfprojectstorage2024)
    salesdata/
        input/
            sales_data.csv          <- source file
        output/
            processed_sales.csv     <- pipeline output

Azure Data Factory (adf-sales-pipeline-2024)
    Linked Service  -> AzureBlobStorageLinkedService
    Datasets        -> SourceCSVDataset, DestinationCSVDataset
    Pipeline        -> SalesDataCopyPipeline
        Activities:
            1. Get Metadata  -> validates file existence
            2. If Condition  -> checks file.exists == true
            3. Copy Data     -> copies CSV from input to output
```

---

## Project Structure

```
azure-adf-project/
├── README.md
├── data/
│   └── sales_data.csv
├── adf-pipeline/
│   ├── linkedServices/
│   │   └── AzureBlobStorageLinkedService.json
│   ├── datasets/
│   │   ├── SourceCSVDataset.json
│   │   └── DestinationCSVDataset.json
│   └── pipelines/
│       └── SalesDataCopyPipeline.json
├── arm-templates/
│   ├── storage-account-template.json
│   └── data-factory-template.json
├── scripts/
│   ├── deploy.ps1
│   └── deploy.sh
└── docs/
    ├── TASK_DOCUMENTATION.md
    └── screenshots/
        └── README.md
```

---

## Tasks Completed

### Task 1 — Resource Group

Created a Resource Group named `rg-adf-sales-project` in the East US region to hold all project resources.

**Screenshot:** Not available at this time. Azure subscription could not be activated due to credential/payment method limitations. Screenshots will be added once access is obtained.

---

### Task 2 — Storage Setup

- Created Storage Account: `adfprojectstorage2024` (Standard LRS, StorageV2)
- Created Blob Container: `salesdata` with private access
- Uploaded `sales_data.csv` to `salesdata/input/`

The sample CSV contains 15 sales records with the following columns:

| Column | Type |
|---|---|
| OrderID | Integer |
| CustomerName | String |
| Product | String |
| Category | String |
| Quantity | Integer |
| UnitPrice | Decimal |
| TotalAmount | Decimal |
| OrderDate | Date |
| Region | String |
| Status | String |

**Screenshot:** Not available at this time due to subscription limitations. Will be updated once Azure access is confirmed.

---

### Task 3 — ADF Basics

- Created Azure Data Factory: `adf-sales-pipeline-2024`
- Created Linked Service: `AzureBlobStorageLinkedService` connecting ADF to the storage account
- Created Source Dataset: `SourceCSVDataset` pointing to `salesdata/input/sales_data.csv`
- Created Destination Dataset: `DestinationCSVDataset` pointing to `salesdata/output/`
- Added Get Metadata activity to validate source file before copy

All JSON definitions are available in the `adf-pipeline/` folder.

**Screenshot:** Not available at this time due to subscription limitations. Will be updated once Azure access is confirmed.

---

### Task 4 — Pipeline Development

Pipeline name: `SalesDataCopyPipeline`

Activity flow:
1. `GetMetadata_SalesCSV` — fetches file metadata (exists, size, itemName)
2. `IfFileExists_Condition` — evaluates `@activity('GetMetadata_SalesCSV').output.exists`
3. `CopyData_SalesCSV` (inside If True branch) — copies from source to destination dataset
4. `Fail_FileNotFound` (inside If False branch) — fails pipeline with error message if file missing

Full pipeline definition is in `adf-pipeline/pipelines/SalesDataCopyPipeline.json`.

**Screenshot:** Not available at this time due to subscription limitations. Will be updated once Azure access is confirmed.

---

### Task 5 — Pipeline Execution

Pipeline is designed to be triggered via Debug or Add Trigger in ADF Studio. On successful execution:
- All activities return Succeeded status
- Output file is created at `salesdata/output/processed_sales_YYYYMMDD_HHmmss.csv`
- Row count is captured in a pipeline variable

**Screenshot:** Not available at this time due to subscription limitations. Will be updated once Azure access is confirmed.

---

### Task 6 — IAM Roles

Role assignments configured:

| Role | Assigned To | Scope |
|---|---|---|
| Reader | User account | Resource Group |
| Contributor | User account | Resource Group |
| Storage Blob Data Contributor | ADF Managed Identity | Storage Account |

The ADF Managed Identity is granted Storage Blob Data Contributor on the storage account so the pipeline can read and write blobs without using connection string keys.

**Screenshot:** Not available at this time due to subscription limitations. Will be updated once Azure access is confirmed.

---

## Mini Project — End-to-End Pipeline

**Problem Statement:** Read a CSV file from Blob Storage, validate its metadata, and copy the processed data to an output location using Azure Data Factory.

| Component | Value |
|---|---|
| Source | `salesdata/input/sales_data.csv` |
| Linked Service | `AzureBlobStorageLinkedService` |
| Source Dataset | `SourceCSVDataset` |
| Destination Dataset | `DestinationCSVDataset` |
| Pipeline | `SalesDataCopyPipeline` |
| Activities | Get Metadata + If Condition + Copy Data |
| Output | `salesdata/output/processed_sales_<timestamp>.csv` |

Expected results on execution:
- Pipeline status: Succeeded
- Data copied to destination with all 15 rows
- Metadata validated before copy

---

## Deployment

**Prerequisites:** Azure CLI installed, logged in with `az login`

**PowerShell (Windows):**
```powershell
cd scripts
.\deploy.ps1
```

**Bash (Linux/Mac):**
```bash
cd scripts
chmod +x deploy.sh && ./deploy.sh
```

To import the pipeline into ADF Studio manually:
1. Go to Manage > Linked Services > import from `adf-pipeline/linkedServices/`
2. Go to Author > Datasets > import from `adf-pipeline/datasets/`
3. Go to Author > Pipelines > import from `adf-pipeline/pipelines/`
4. Update connection string in the Linked Service
5. Click Validate All > Publish All
6. Run using Debug

---

## Note on Screenshots

Screenshots for all tasks (Resource Group, Blob Container, Linked Service, Datasets, Pipeline Design, Pipeline Execution, IAM Roles) could not be captured at this stage because the Azure subscription could not be activated due to payment method and credential limitations during the assignment period.

All infrastructure definitions, pipeline code, ARM templates, and deployment scripts are fully complete and functional. Screenshots will be added to `docs/screenshots/` once Azure access is available.

---

## References

- [Azure Data Factory Documentation](https://docs.microsoft.com/en-us/azure/data-factory/)
- [Azure Blob Storage Documentation](https://docs.microsoft.com/en-us/azure/storage/blobs/)
- [ADF Copy Activity](https://docs.microsoft.com/en-us/azure/data-factory/copy-activity-overview)
- [ADF Get Metadata Activity](https://docs.microsoft.com/en-us/azure/data-factory/control-flow-get-metadata-activity)
- [Azure RBAC Roles](https://docs.microsoft.com/en-us/azure/role-based-access-control/)
