datacenter = "APP_ENV"

server {
  enabled = true
  bootstrap_expect = 1
}

acl {
  enabled = true
}


data_dir  = "TMSK_NOMAD_DATA_DIR"

consul {
  address             = "127.0.0.1:TMSK_CONSUL_SERVER_PORT"
  server_service_name = "nomad-server-APP_ENV"
  auto_advertise      = true
  server_auto_join    = true
  client_auto_join    = true
  token = "TMSK_CONSUL_SERVER_TOKEN"
}

bind_addr = "0.0.0.0"
advertise {
  http = "TMSK_NOMAD_SERVER_ADDR"
  rpc  = "TMSK_NOMAD_SERVER_ADDR"
  serf = "TMSK_NOMAD_SERVER_ADDR"
}
