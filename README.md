# Enterprise DevSecOps Pipeline - DataFlow Analytics Integration

![Security Pipeline](https://img.shields.io/badge/Security-Enterprise-orange)
![GitLab CI](https://img.shields.io/badge/CI%2FCD-GitLab-red)
![Azure](https://img.shields.io/badge/Cloud-Azure-blue)

## Project Overview

This repository implements an enterprise-grade DevSecOps pipeline for **DataFlow Analytics**, a newly acquired subsidiary of NexusCore Technologies. The pipeline brings security automation to an organization with 200+ enterprise clients processing sensitive data analytics.

### Business Context
- **Client**: NexusCore Technologies / DataFlow Analytics (M&A Integration)
- **Challenge**: Acquired company had zero security scanning, posing compliance risks
- **Solution**: Enterprise DevSecOps pipeline with GitLab CI/CD and Azure deployment

## Security Tools Implemented

| Tool | Purpose | Stage |
|------|---------|-------|
| **Semgrep** | Static Application Security Testing (SAST) | Build |
| **Snyk** | Software Composition Analysis (SCA) | Build |
| **Checkov** | Infrastructure as Code Security | Build |
| **GitLab Secret Detection** | Credential Scanning | Pre-commit |

## Architecture

Developer Push --> GitLab CI/CD --> Security Scans --> Docker Build --> Azure Deployment

Security stages:
- SAST with Semgrep
- SCA with Snyk
- Secret scanning with GitLab
- IaC scanning with Checkov

## Security Findings Summary

### SAST Findings
- SQL Injection vulnerabilities
- Command injection risks
- Insecure deserialization

### SCA Findings
- CVE-2020-14343 in PyYAML
- Multiple Django 3.2.0 vulnerabilities
- Outdated Flask with security patches

### IaC Findings
- Azure Storage without HTTPS enforcement
- NSG rules allowing unrestricted access
- SQL Server firewall misconfigurations

## Skills Demonstrated

- GitLab CI/CD pipeline design
- Static Application Security Testing
- Software Composition Analysis
- Infrastructure as Code security
- Azure infrastructure with Terraform
- Enterprise DevSecOps workflow

## Multi-Platform Expertise

This is **Project 2** of the Cyber Agoge DevSecOps series:

- **Project 1**: GitHub Actions + AWS
- **Project 2**: GitLab CI/CD + Azure

Together, these projects demonstrate versatility across major DevOps platforms.

## About This Project

Built as part of the **Cyber Agoge DevSecOps Bootcamp**.

---

*Note: Vulnerabilities are intentional for educational purposes. Never deploy to production.*
