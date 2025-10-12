resource "azurerm_network_security_group" "nsg" {
  for_each            = var.nsgs_config
  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  
  tags = var.common_tags
}

# Network Security Rules - Created as separate resources
resource "azurerm_network_security_rule" "nsg_rules" {
  for_each = merge([
    for nsg_key, nsg in var.nsgs_config : merge(
      {
        for rule_key, rule in nsg.inbound_rules : "${nsg_key}-inbound-${rule_key}" => {
          nsg_name                   = nsg.name
          nsg_key                    = nsg_key
          rule_name                  = rule.name
          priority                   = rule.priority
          direction                  = rule.direction
          access                     = rule.access
          protocol                   = rule.protocol
          source_port_range          = rule.source_port_range
          destination_port_range     = rule.destination_port_range
          source_address_prefix      = rule.source_address_prefix
          destination_address_prefix = rule.destination_address_prefix
        }
      },
      {
        for rule_key, rule in nsg.outbound_rules : "${nsg_key}-outbound-${rule_key}" => {
          nsg_name                   = nsg.name
          nsg_key                    = nsg_key
          rule_name                  = rule.name
          priority                   = rule.priority
          direction                  = rule.direction
          access                     = rule.access
          protocol                   = rule.protocol
          source_port_range          = rule.source_port_range
          destination_port_range     = rule.destination_port_range
          source_address_prefix      = rule.source_address_prefix
          destination_address_prefix = rule.destination_address_prefix
        }
      }
    )
  ]...)

  name                        = each.value.rule_name
  priority                    = each.value.priority
  direction                   = each.value.direction
  access                      = each.value.access
  protocol                    = each.value.protocol
  source_port_range           = each.value.source_port_range
  destination_port_range      = each.value.destination_port_range
  source_address_prefix       = each.value.source_address_prefix
  destination_address_prefix  = each.value.destination_address_prefix
  resource_group_name         = var.resource_group_name
  network_security_group_name = azurerm_network_security_group.nsg[each.value.nsg_key].name
}

resource "azurerm_virtual_network" "vnet" {
  resource_group_name = var.resource_group_name
  location            = var.location
  name                = var.vnet_config.name
  address_space       = var.vnet_config.address_space
  
  tags = var.common_tags

  dynamic "subnet" {
    for_each = var.subnets_config
    content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
      security_group   = azurerm_network_security_group.nsg[subnet.key].id
    }
  }
}
