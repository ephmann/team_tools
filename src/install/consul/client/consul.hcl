datacenter = "APP_ENV"
data_dir = "TMSK_CONSUL_DATA_DIR"
log_level = "DEBUG"
node_name = "consul-client-APP_NODE"
server = false
encrypt = "TMSK_CONSUL_ENCRYPT_TOKEN"
disable_keyring_file = true
bind_addr = "TMSK_CONSUL_CLIENT_ADDR"
retry_join = ["TMSK_CONSUL_SERVER_ADDR"]
acl = {
  "enabled" = true
  "tokens" = {
    "default" = "TMSK_CONSUL_SERVER_TOKEN"
  }
}
