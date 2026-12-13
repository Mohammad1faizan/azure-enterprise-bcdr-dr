# ==============================================================================
# Azure Enterprise BCDR & Disaster Recovery Engineering
# ==============================================================================

<p align="center">
  <img src="https://img.shields.io/badge/Azure%20Site%20Recovery-BCDR-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/Terraform-Recovery%20Vault-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/RTO%20%2F%20RPO-Validated-10B981?style=for-the-badge" />
</p>

Enterprise **Backup & Disaster Recovery (BCDR)** architecture using Azure Site Recovery (ASR), Azure Backup, Recovery Services Vault (GRS), cross-region replication, automated failover/failback runbooks, RTO/RPO validation, and DR drill compliance reporting.

---

## BCDR Replication & Failover Flow

```mermaid
flowchart LR
    Primary["Primary Region (East US 2)"] -->|Continuous Replication| ASR["Azure Site Recovery"]
    Primary -->|Daily Snapshot| RSV["Recovery Services Vault (GRS)"]
    ASR -->|Automated Failover| Secondary["DR Region (Central US)"]
    RSV -->|Cross-Region Restore| Secondary
    Secondary -->|DR Drill Validation| Report["RTO / RPO Compliance Report"]
```

---

## Repository Structure

```text
azure-enterprise-bcdr-dr/
├── main.tf                         # Recovery Services Vault (GRS) & Backup Policy
├── variables.tf                # Primary/DR region & retention variables
├── terraform.tfvars.example        # Sample non-secret configuration
├── .gitignore                      # Excludes .tfstate, .terraform/, *.tfvars
├── runbooks/
│   └── dr-failover-validation.ps1  # Automated DR drill & RTO/RPO validation script
└── README.md
```

---

## Quick Start

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
terraform plan -out=tfplan
```
