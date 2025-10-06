output "db_host" {
  value = "${azurerm_mssql_server.main.name}.database.windows.net"
}

output "db_port" {
  value = 1433
}

output "db_name" {
  value = azurerm_mssql_database.db.name
}

output "db_username" {
  value = azurerm_mssql_server.main.administrator_login
}

output "db_password" {
  value     = var.admin_password
  sensitive = true
}

output "sql_private_ip" {
  value = azurerm_private_endpoint.sql_private_ep.private_service_connection[0].private_ip_address
}