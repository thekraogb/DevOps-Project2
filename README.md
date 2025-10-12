# Burger Builder App — Azure Deployment Project

## Table of Contents

- [Overview](#overview)
- [Tech Stack](#tech-stack)
- [Project Structure](#Project-Structure)
- [Infrastructure Overview](#Infrastructure-Overview)
- [Deployment Workflow](#deployment-workflow)
- [Deployment Workflow](#deployment-workflow)
- [Validation & Testing](#Validation-&-Testing)

## Overview

This project involves designing, implementing, and deploying the Burger Builder App's Infrastructure using **Microsoft Azure** and **Terraform**. It features a scalable, automated, and secure deployment pipelines that integrates the app’s frontend, backend, and database within the Azure cloud environment.

## Tech Stack

**Frontend:** React 18 + TypeScript, Vite, React Router, Axios, Context API, CSS Modules  
**Backend:** Java, Spring Boot, Maven  
**Infrastructure & Deployment:** Microsoft Azure, Terraform (IaC), GitHub Actions (CI/CD)

## Infrastructure & Deployment

- Microsoft Azure
- Terraform (IaC)
- GitHub Actions (CI/CD)

## Project Structure

```
├── .github/
│ └── workflows/
│ ├── backend-workflow.yml # CI/CD pipeline for backend deployment
│ ├── frontend-workflow.yml # CI/CD pipeline for frontend deployment
│ └── infra-workflow.yml # Infrastructure provisioning workflow using Terraform
│
├── Docs/
│ ├── architecture-diagram.jpeg # System architecture diagram
│ └── (Additional screenshots, visuals, or documentation files)
│
├── app/
│ ├── frontend/ # React + TypeScript frontend
│ ├── backend/ # Spring Boot backend
│ ├── environment.env # Environment configuration file
│ ├── environment.env.example # Example environment template
│ └── README.md # App-specific documentation
│
├── terraform/
│ ├── modules/
│ │ ├── azurerm_container_apps/
│ │ │ ├── main.tf
│ │ │ ├── outputs.tf
│ │ │ └── variables.tf
│ │ ├── azurerm_dns_zone/
│ │ ├── azurerm_gateway/
│ │ ├── azurerm_public_ip/
│ │ ├── azurerm_resource_group/
│ │ ├── azurerm_sql/
│ │ ├── azurerm_subnets/
│ │ ├── azurerm_vnet/
│ │ └── monitoring/
│ │ ├── main.tf
│ │ ├── outputs.tf
│ │ └── variables.tf
│ │
│ ├── locals.tf # Local variables for Terraform configurations
│ ├── main.tf # Root module defining core infrastructure resources
│ ├── outputs.tf # Terraform output values
│ └── provider.tf # Provider configuration (Azure setup)
│
├── .gitignore
└── README.md
```

## Infrastructure Overview

The deployment architecture includes:

- **Container App Service** for hosting the frontend and backend applications
- **Azure Database (MySQL)** for backend data storage
- **Azure Resource Group** for logical grouping of all resources
- **Azure Virtual Network and Subnets** for secure networking
- **Azure Monitor / Log Analytics** for tracking system performance and logs

![System Architecture](./Docs/architecture-diagram.jpeg)

## Deployment Workflow

The deployment of the Burger App is fully automated using **three GitHub Actions workflows**. All workflows are triggered **manually** and must be run in the following order:

1. **Infrastructure Provisioning**

   - Trigger the `infra-workflow.yml` workflow.
   - This workflow provisions all necessary Azure resources using Terraform.
   - Wait until all resources are successfully created before proceeding.

2. **Backend Deployment**

   - Trigger the `backend-workflow.yml` workflow.
   - This workflow deploys the Spring Boot backend to the Azure environment provisioned in the first step.
   - It ensures the backend service is running and accessible via the provided URLs or connection strings from Terraform outputs.

3. **Frontend Deployment**
   - Trigger the `frontend-workflow.yml` workflow.
   - This workflow deploys the React + TypeScript frontend.
   - The frontend is configured to communicate with the backend using the endpoints provided in the Terraform outputs.

**Note:**

- The workflows must be run in the above order: **Infra → Backend → Frontend**.
- All workflows are **manual triggers** in GitHub Actions, so you need to start each one from the Actions tab.
- After the final workflow completes, the application will be fully deployed and accessible through the provisioned frontend URL.

## Validation & Testing

After deployment, you can validate that the Burger App is working correctly by Verifying the applcation gateway URL

- **Application Gateway URL:** `http://<your-app-gateway-url>`

Open the URL in your browser to ensure the frontend loads and the backend API is accessible through the gateway.

## Team Members

- **Norah Alshahrani**
- **Ferhad Baaqieel**
- **Khalid Alabdali**
- **Thekra Alzahrani**
- **Ahmed Basuwaiteen**
