# Azure DevOps CI/CD & DevSecOps Pipelines

![Azure Pipelines](https://img.shields.io/badge/Azure_Pipelines-YAML-0078D4?style=for-the-badge&logo=azuredevops)
![DevSecOps](https://img.shields.io/badge/DevSecOps-tfsec%20%7C%20Checkov-10B981?style=for-the-badge)
![Deployment Slots](https://img.shields.io/badge/Zero_Downtime-Slot_Swap-8B5CF6?style=for-the-badge)

Reusable multi-stage Azure Pipelines YAML templates for **Azure AI Landing Zone** deployments: alidate, security-scan, cost-estimation, pply with **Deployment Slots (Stage -> Production + Last Good rollback)**, and scheduled drift-detection.

## CI/CD Pipeline Flow

```mermaid
flowchart LR
    Commit["Git Push / PR"] --> Validate["Stage 1: Validate & Lint"]
    Validate --> SecScan["Stage 2: Security Scan (Checkov / tfsec)"]
    SecScan --> CostEst["Stage 3: FinOps Cost Estimation"]
    CostEst --> StageSlot["Stage 4: Deploy to Stage Slot"]
    StageSlot -->|Health Check Pass| ProdSwap["Stage 5: Swap to Production (Keep Last Good)"]
    ProdSwap --> Drift["Stage 6: Scheduled Drift Detection"]
```

## Repository Structure

```text
azure-devops-cicd-pipelines/
├── pipelines/
│   └── azure-pipelines-ai-lz.yml
├── templates/stages/
│   ├── validate.yml
│   ├── security-scan.yml
│   ├── cost-estimation.yml
│   ├── apply-and-slot-swap.yml
│   └── drift-detection.yml
├── scripts/
│   └── slot-swap-healthcheck.ps1
├── .gitignore
└── LICENSE
```