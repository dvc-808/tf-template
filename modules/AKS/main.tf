resource "azurerm_kubernetes_cluster" "example" {
  name                = "cuongaks"
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = "cuongpocaks"
  sku_tier            = "Free" 
 
  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  default_node_pool {
    name           = "system"
    node_count     = 1
    vm_size        = "Standard_A2_v2" 
    vnet_subnet_id = var.aks_subnet_id
    max_pods       = 30       
  }

  network_profile {
    network_plugin    = "azure"
    service_cidr      = "172.16.0.0/16"   # Kubernetes services - completely separate from VNet (10.0.0.0/16)
    dns_service_ip    = "172.16.0.10"     # Must be within service_cidr
    load_balancer_sku = "standard"        # Required for production load balancer features
    outbound_type     = "loadBalancer"    # Nodes use load balancer for internet access
    
    # Load Balancer profile for better control
    load_balancer_profile {
      managed_outbound_ip_count = 1       
    }
  }

  identity {
    type = "SystemAssigned"
  }
}

# User Assigned Managed Identity for Workload Identity (to access Key Vault)
resource "azurerm_user_assigned_identity" "workload_identity" {
  name                = var.workload_identity_config.identity_name
  location            = var.location
  resource_group_name = var.resource_group_name
}

# Federated Identity Credential - Links Azure Managed Identity to K8s Service Account
resource "azurerm_federated_identity_credential" "workload_identity" {
  name                = "${var.workload_identity_config.service_account_name}-federated-credential"
  resource_group_name = var.resource_group_name
  parent_id           = azurerm_user_assigned_identity.workload_identity.id
  audience            = ["api://AzureADTokenExchange"]
  issuer              = azurerm_kubernetes_cluster.example.oidc_issuer_url
  subject             = "system:serviceaccount:${var.workload_identity_config.service_account_namespace}:${var.workload_identity_config.service_account_name}"
}
