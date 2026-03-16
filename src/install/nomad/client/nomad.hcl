datacenter = "APP_ENV"
data_dir = "TMSK_NOMAD_DATA_DIR"
bind_addr = "TMSK_NOMAD_CLIENT_ADDR"

consul {
  address             = "127.0.0.1:TMSK_CONSUL_SERVER_PORT"
  client_service_name = "nomad-client-APP_ENV"
  auto_advertise      = true
  server_auto_join    = true
  client_auto_join    = true
  token = "TMSK_CONSUL_SERVER_TOKEN"
}

client {
  enabled = true
  servers = ["TMSK_NOMAD_SERVERS_ADDR:TMSK_NOMAD_SERVER_PORT"]

  server_join {
    retry_join = [ "TMSK_NOMAD_SERVERS_ADDR:TMSK_NOMAD_SERVER_PORT" ]
    retry_interval = "5s"
  }
}
