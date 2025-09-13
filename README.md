# Terraform Module Chaining Demo

Demonstrates how to chain Terraform modules with dependencies. Shows a practical example where one module must complete before another begins execution.

## Scenario

This demo simulates:
1. **Cluster Module**: Provisions a Kubernetes cluster
2. **App Module**: Deploys applications to the cluster (waits for cluster)

## Module Dependency Methods

### Method 1: Output References (Recommended)
```hcl
module "cluster" {
  source = "./modules/cluster"
}

module "app" {
  source = "./modules/app"
  cluster_id = module.cluster.cluster_id  # Creates dependency
}
```

### Method 2: Explicit Dependencies
```hcl
module "app" {
  source = "./modules/app"
  depends_on = [module.cluster]  # Use when no output to reference
}
```

## Usage

```bash
terraform init
terraform apply
```

**Execution Order:**
1. Cluster module runs first
2. App module waits for cluster completion
3. Check generated files: `cluster_provisioned.txt` and `app_deployed.txt`

## Key Benefits

- **Controlled execution order** - Resources created in correct sequence
- **Data flow** - Outputs from one module feed into another
- **Modularity** - Related resources organized separately
- **Reusability** - Modules work across environments

## Best Practice

Always prefer output references over `depends_on` when possible - it creates explicit data flow and clearer dependencies.
