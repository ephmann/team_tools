bootstrap = true
server = true
node_name = "consul-server-APP_ENV"
datacenter = "APP_ENV"
data_dir = "TMSK_CONSUL_DATA_DIR"
encrypt = "TMSK_CONSUL_ENCRYPT_TOKEN"
log_level = "DEBUG"
enable_syslog = true
bind_addr = "TMSK_CONSUL_SERVER_ADDR"
client_addr = "0.0.0.0"
retry_join = ["TMSK_CONSUL_SERVER_ADDR"]
acl = {
  "enabled" = true
  "default_policy" = "deny"
  "tokens" = {
    "default" = "TMSK_CONSUL_SERVER_TOKEN"
  }
}