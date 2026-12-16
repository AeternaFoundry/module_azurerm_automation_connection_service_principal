output "automation_connection_service_principals_id" {
  description = "Map of id values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no id are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.id if v.id != null && length(v.id) > 0 }
}
output "automation_connection_service_principals_application_id" {
  description = "Map of application_id values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no application_id are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.application_id if v.application_id != null && length(v.application_id) > 0 }
}
output "automation_connection_service_principals_automation_account_name" {
  description = "Map of automation_account_name values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no automation_account_name are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.automation_account_name if v.automation_account_name != null && length(v.automation_account_name) > 0 }
}
output "automation_connection_service_principals_certificate_thumbprint" {
  description = "Map of certificate_thumbprint values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no certificate_thumbprint are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.certificate_thumbprint if v.certificate_thumbprint != null && length(v.certificate_thumbprint) > 0 }
}
output "automation_connection_service_principals_description" {
  description = "Map of description values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no description are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.description if v.description != null && length(v.description) > 0 }
}
output "automation_connection_service_principals_name" {
  description = "Map of name values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no name are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.name if v.name != null && length(v.name) > 0 }
}
output "automation_connection_service_principals_resource_group_name" {
  description = "Map of resource_group_name values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no resource_group_name are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.resource_group_name if v.resource_group_name != null && length(v.resource_group_name) > 0 }
}
output "automation_connection_service_principals_subscription_id" {
  description = "Map of subscription_id values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no subscription_id are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.subscription_id if v.subscription_id != null && length(v.subscription_id) > 0 }
}
output "automation_connection_service_principals_tenant_id" {
  description = "Map of tenant_id values across all automation_connection_service_principals, keyed the same as var.automation_connection_service_principals except keys with no tenant_id are omitted"
  value       = { for k, v in azurerm_automation_connection_service_principal.automation_connection_service_principals : k => v.tenant_id if v.tenant_id != null && length(v.tenant_id) > 0 }
}

