# Apigee Data Collectors & Custom Reports Dynamic Terraform Template

This directory contains a single consolidated Terraform template to provision the required Apigee Data Collectors and custom Analytics reports for AI Gateway templates.

It uses a highly advanced, self-healing **dynamic lookup pattern** directly in the HCL template:
- During the `plan` phase, it queries the Apigee REST API using an `external` data source to check for the presence of each collector.
- If a collector already exists, it is excluded from creation, avoiding any `409 Conflict` errors.
- If a collector does not exist, Terraform creates it seamlessly.
- Additionally, it defines and deploys custom reports directly leveraging these collectors.

All configuration (providers, variables, resources, and outputs) is self-contained in: **[main.tf](file:///home/tyayers/projects/gcp-samples/ai-gateway-templates/tf/main.tf)**.

## Prerequisites

- **Terraform** v1.3.0 or higher.
- **Google Cloud Terraform Provider** v7.33.0 or higher (required for `google_apigee_data_collector`).
- **External Provider** v2.0.0 or higher.

---

## Managed Data Collectors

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

## Managed Custom Analytics Reports

The template deploys the following custom report definitions inside your Apigee organization:

### 1. AI Model Usage and Latency (`ai_model_usage_latency`)
* **Display Name**: AI Model Usage and Latency
* **Chart Type**: Column (`col`)
* **Time Aggregation Unit**: `hour`
* **Metrics**:
  * `dc_ai_total_token_count` (sum)
  * `dc_ai_time_first_token` (avg)
  * `message_count` (sum) - *Standard Apigee Request Count*
* **Dimensions**: `["apiproxy", "dc_ai_model", "dc_ai_response_type"]`

### 2. AI Cost Center Allocation (`ai_cost_center_allocation`)
* **Display Name**: AI Cost Center Allocation
* **Chart Type**: Column (`col`)
* **Time Aggregation Unit**: `day`
* **Metrics**:
  * `dc_ai_total_token_count` (sum)
  * `dc_ai_prompt_token_count` (sum)
  * `dc_ai_response_token_count` (sum)
* **Dimensions**: `["dc_ai_cost_center", "dc_ai_model"]`

### 3. AI Token Counts by Model and User (`ai_token_counts_by_model_user`)
* **Display Name**: AI Token Counts by Model and User
* **Chart Type**: Column (`col`)
* **Time Aggregation Unit**: `day`
* **Metrics**:
  * `dc_ai_total_token_count` (sum)
  * `dc_ai_prompt_token_count` (sum)
  * `dc_ai_response_token_count` (sum)
* **Dimensions**: `["dc_ai_model", "developer_email"]`

### 4. AI Time to First Token by Model (`ai_time_to_first_token_by_model`)
* **Display Name**: AI Time to First Token by Model
* **Chart Type**: Line (`line`)
* **Time Aggregation Unit**: `hour`
* **Metrics**:
  * `dc_ai_time_first_token` (avg)
* **Dimensions**: `["dc_ai_model"]`

> [!NOTE]
> The custom report resource includes self-healing logic: it will check if the report definition already exists and issue a `PUT` update rather than failing on duplicate creation (`POST`). When running `terraform destroy`, these report definitions are cleanly removed from your organization.

---

## Usage (CLI Variable Injection)

### 1. Initialize the Directory
```bash
terraform init
```

### 2. Preview the Plan
```bash
terraform plan -var="project_id=your-gcp-project-id"
```

### 3. Apply the Configuration
To deploy the data collectors and reports:
```bash
terraform apply -var="project_id=your-gcp-project-id"
```
E.g., to supply a custom organization ID directly:
```bash
terraform apply -var="project_id=your-gcp-project-id" -var="apigee_org_id=organizations/custom-org"
```
