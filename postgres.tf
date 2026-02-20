data "azurerm_resource_group" "rg" {
  name = "A-database"
}

resource "azurerm_postgresql_flexible_server" "postgresql" {
  name                = "a-postgres-tf"
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location

  administrator_login           = "citus"
  administrator_password        = "Azureuser123"
  sku_name                      = "B_Standard_B2s"
  version                       = "11"
  storage_mb                    = 32768
  backup_retention_days         = 7
  geo_redundant_backup_enabled  = false
  zone                          = false
  public_network_access_enabled = true

}

resource "azurerm_postgresql_flexible_server_firewall_rule" "allow_all" {
  name             = "allow-all"
  server_id        = azurerm_postgresql_flexible_server.postgresql.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "255.255.255.255"
}

resource "azurerm_postgresql_flexible_server_database" "sonarqube" {
  name      = "sonarqube"
  server_id = azurerm_postgresql_flexible_server.postgresql.id
  charset   = "UTF8"
  collation = "en_US.utf8"
}