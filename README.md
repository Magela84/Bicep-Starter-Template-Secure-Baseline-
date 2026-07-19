# Bicep Starter Template – Secure Azure Baseline

## Overview
A production-grade **Azure Bicep starter template** that delivers a secure, opinionated baseline for cloud workloads. Designed for rapid onboarding, automation, and security best practices—enabling teams to deploy governed environments with minimal manual effort.

## Problem Statement
Many teams lack:
- **Repeatable, secure IaC templates** for Azure resource provisioning
- **Built-in security controls and policies** from day one
- **Quick onboarding** and consistency across environments

This template bridges the gap by combining modular Bicep code, security baselines, and automation.

## What’s Included
- **Modular Bicep templates** for core Azure resources (VNet, NSG, Key Vault, Storage, App Service, etc.)
- **Secure defaults:** Private endpoints, default-deny NSGs, diagnostic logging, and RBAC
- **Parameterization:** Easy customization for different projects and environments
- **Azure Policy assignments** for baseline compliance
- **Deployment scripts** using Azure CLI and PowerShell
- **Sample pipelines** (YAML) for GitHub Actions/Azure Pipelines integration
- **Documentation:** Usage, customization, and security notes

## Technologies Used
- **Azure Bicep**
- **Azure CLI** / **PowerShell**
- **Azure Policy**
- **GitHub Actions** / **Azure Pipelines**
- **RBAC**, **Key Vault**, **NSGs**, **Private Endpoints**
2. Review and customize `parameters` in the Bicep files for your environment.
3. Deploy using Azure CLI:
4. Optionally, integrate with provided CI/CD pipeline templates.
5. Review output for deployed resources and security compliance.

## Value Delivered
- **Accelerates secure Azure adoption** with ready-to-use, auditable templates
- **Reduces manual work** and misconfiguration risk
- **Enforces security best practices** from the start
- **Reusable foundation** for projects, proofs of concept, and production workloads

## Author
**Magela Bobby Akinola**  
[LinkedIn](https://linkedin.com/in/magela-akinola) | [Portfolio](https://magela84.github.io/magela-portfolio-website/) | [GitHub](https://github.com/Magela84)

## Usage
1. Clone the repo:
