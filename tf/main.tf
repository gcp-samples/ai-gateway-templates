terraform {
  required_version = ">= 1.3.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 7.33.0"
    }
    external = {
      source  = "hashicorp/external"
      version = ">= 2.0.0"
    }
  }
}

variable "project_id" {
  type        = string
  description = "The Google Cloud Project ID where Apigee is provisioned."
}

variable "apigee_org_id" {
  type        = string
  description = "The Apigee Organization ID. If not specified, it defaults to 'organizations/<project_id>'."
  default     = ""
}

locals {
  org_id   = var.apigee_org_id != "" ? var.apigee_org_id : "organizations/${var.project_id}"
  org_name = var.apigee_org_id != "" ? replace(var.apigee_org_id, "organizations/", "") : var.project_id

  # Define the 7 data collectors as requested
  data_collectors = {
    dc_ai_model = {
      description = "Model name"
      type        = "STRING"
    }
    dc_ai_cost_center = {
      description = "Model cost center"
      type        = "STRING"
    }
    dc_ai_total_token_count = {
      description = "Total token count"
      type        = "INTEGER"
    }
    dc_ai_prompt_token_count = {
      description = "Prompt token count"
      type        = "INTEGER"
    }
    dc_ai_response_token_count = {
      description = "Response token count"
      type        = "INTEGER"
    }
    dc_ai_response_type = {
      description = "Model response type"
      type        = "STRING"
    }
    dc_ai_time_first_token = {
      description = "Time to first token (ms)"
      type        = "INTEGER"
    }
  }
}

# Resiliency: Use external provider to query the Apigee REST API during plan phase
data "external" "collector_check" {
  for_each = local.data_collectors

  program = ["bash", "-c", <<EOT
    ACCESS_TOKEN=$(gcloud auth application-default print-access-token 2>/dev/null)
    if [ -z "$ACCESS_TOKEN" ]; then
      # If no token, return false to prevent blocking plan phase in headless/CI environments
      echo '{"exists": "false"}'
      exit 0
    fi
    HTTP_STATUS=$(curl -s -o /dev/null -w "%%{http_code}" -X GET \
      "https://apigee.googleapis.com/v1/organizations/${local.org_name}/datacollectors/${each.key}" \
      -H "Authorization: Bearer $ACCESS_TOKEN")
    if [ "$HTTP_STATUS" -eq 200 ]; then
      echo '{"exists": "true"}'
    else
      echo '{"exists": "false"}'
    fi
  EOT
  ]
}

locals {
  # Filter map to exclude collectors that already exist on Apigee
  collectors_to_create = {
    for k, v in local.data_collectors : k => v
    if data.external.collector_check[k].result["exists"] == "false"
  }
}

resource "google_apigee_data_collector" "collectors" {
  for_each = local.collectors_to_create

  org_id            = local.org_id
  data_collector_id = each.key
  description       = each.value.description
  type              = each.value.type
}

output "data_collectors" {
  description = "The newly created Apigee Data Collectors (excludes already existing ones)."
  value = {
    for k, v in google_apigee_data_collector.collectors : k => {
      id                = v.id
      data_collector_id = v.data_collector_id
      name              = v.name
      description       = v.description
      type              = v.type
    }
  }
}
