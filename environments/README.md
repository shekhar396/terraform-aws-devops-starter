# Environments

This directory contains environment-specific Terraform configurations.

Planned environments:

- `dev` for development and testing
- `prod` for production-grade infrastructure

Each environment should call reusable modules from `../modules` and provide its own values, backend configuration, and operational controls.
