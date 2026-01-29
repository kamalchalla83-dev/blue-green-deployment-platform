# Blue-Green Deployment Platform with Automated Rollback

## Overview
This project demonstrates a zero-downtime blue-green deployment strategy with
automated health checks and rollback.

## Key Features
- Blue-green deployment model
- Health-based traffic switching
- Automated rollback on failure
- Infrastructure defined via Terraform

## Workflow
1. New version is deployed to inactive environment
2. Health checks validate readiness
3. Traffic is switched if healthy
4. Automatic rollback on failure

## Why Blue-Green?
- Eliminates downtime
- Reduces deployment risk
- Enables fast rollback

## Future Improvements
- Load balancer integration
- Canary deployments
- CI/CD pipeline integration

## Author
Sai Kamal Challa

