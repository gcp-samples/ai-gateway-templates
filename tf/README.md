# Apigee Data Collectors Dynamic Terraform Template

This directory contains a single consolidated Terraform template to provision the required Apigee Data Collectors for AI Gateway templates.

It uses a highly advanced, self-healing **dynamic lookup pattern** directly in the HCL template:
- During the `plan` phase, it queries the Apigee REST API using an `external` data source to check for the presence of each collector.
- If a collector already exists, it is excluded from creation, avoiding any `409 Conflict` errors.
- If a collector does not exist, Terraform creates it seamlessly.

All configuration (providers, variables, resources, and outputs) is self-contained in: **[main.tf](file:///home/tyayers/projects/gcp-samples/ai-gateway-templates/tf/main.tf)**.

## Prerequisites

- **Terraform** v1.3.0 or higher.
- **Google Cloud Terraform Provider** v7.33.0 or higher (required for `google_apigee_data_collector`).
- **External Provider** v2.0.0 or higher.

## Provisioned Data Collectors

The template manages the following 7 Data Collectors:

| Data Collector ID | Type | Description |
| :--- | :--- | :--- |
| `dc_ai_model` | `STRING` | Model name |
| `dc_ai_cost_center` | `STRING` | Model cost center |
| `dc_ai_total_token_count` | `INTEGER` | Total token count |
| `dc_ai_prompt_token_count` | `INTEGER` | Prompt token count |
| `dc_ai_response_token_count` | `INTEGER` | Response token count |
| `dc_ai_response_type` | `STRING` | Model response type |
| `dc_ai_time_first_token` | `INTEGER` | Time to first token (ms) |

---

## Usage (CLI Variable Injection)

Since the template dynamically detects existing collectors and has variables built-in, you can run it purely from the command line:

### 1. Initialize the Directory
```bash
terraform init
```

### 2. Preview the Plan
To preview the changes (it will show `0 to add` if all collectors already exist):
```bash
terraform plan -var="project_id=your-gcp-project-id"
```

### 3. Apply the Configuration
To deploy the missing collectors:
```bash
terraform apply -var="project_id=your-gcp-project-id"
```

> [!TIP]
> If your Apigee Organization ID differs from `organizations/<project_id>`, you can also pass the `apigee_org_id` variable directly via the CLI:
> ```bash
> terraform apply -var="project_id=your-gcp-project-id" -var="apigee_org_id=organizations/custom-org"
> ```
