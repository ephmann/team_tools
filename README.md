![logo.png](https://bct.in0.pw/api/v1/buckets/shared-media/objects/download?preview=true&amp;prefix=bG9nby5wbmc=&amp;version_id=null)

# TEAM Infrastructure
_____________________________



## BASE ARCHITECTURE SCHEMA

### Traffic management

There is the only point that is available from outside and this point is managed by
**Caddy Reverse Proxy Server**. There are no any ports available from outside except `22`, `80` and `443`.
API Gateway (TEAM uses **Apache Apisix**) lives behind the reverse proxy and can listen nothing except Caddy.
API Gateway has got no direct access to endpoints.

And there are just two rules to manage all `North-South` TEAM traffic:

1. Everything you want to handle via `subdomains` should be managed using **Caddy**.
2. Any traffic you want to handle via `uri` is to be managed by **Apache Apisix**

### Traffic restrictions

1. There are no any ports available from an outside on a `Client Nodes`. 
   Iptable rules are set to give access `Server Node` and `Gateway Node` only.
   Consul requires `8000:8003 tcp proto` and `8500` ports range 
   Nomad requires `4646:4648 tcp proto` ports range
   TEAM requires `7000:7020 tcp proto` and `9010` ports range
2. There are no any ports available from an outside on the `Server Node`. 
   Iptable rules are set to give access `Gateway Node` and `Client Nodes`.
   Consul requires `8000:8003 tcp proto` and `8500` ports range 
   Nomad requires `4646:4648 tcp proto` ports range
   TEAM requires `7000:7020 tcp proto` and `9010` ports range

TEAM currently doesn't care of `East-West` traffic cause of out of needs, but it could be done using
`Consul` and `Nomad` with no pain.

### Domain restrictions

There are two kind of domains that TEAM being making with:
1. Public domains - a domain names that could be used in `Response rewrite` 
   rules to be shown
2. Private domains - a real domains that names are available to be seen just trusted services

### Applications

All applications are deployed and run under the `Nomad Cluster` control. `Nomad Cluster` has one server and any clients
you want to deploy and run services. Clients are separated beetween `Datacenters` and `Zones` to be sure that any
application is in the right environment and namespace.
All applications have got healthcheck endpoints to be easily checked by alrting services. `Consul Server` is set up to do all 
health check job.

## CONFIGURATION

### The Basics

Before you start you must create at least one standalone `Vault Server` and enable `Secret Management System`
with the type of `KV Version1`. 
Create in the root of store a secret named `team_global` with the following variables:
```
{
  "APISIX_VERSION": "3.9.0", 
  "APP_TZ": "Europe/Moscow",
  "GITLAB_ADMIN": "team_main",
  "GITLAB_API_URL": "gitlab.com/api/v4",
  "GITLAB_CORE": null,
  "GITLAB_CORE_ID": null,
  "GITLAB_GROUP": null,
  "GITLAB_GROUP_ID": null,
  "GITLAB_PASSWORD": null,
  "GITLAB_REGISTRY_URL": "registry.gitlab.com",
  "GITLAB_TOKEN": null,
  "GITLAB_TOKEN_NAME": null,
  "GITLAB_URL": "gitlab.com",
  "GITLAB_USER": null,
  "NOMAD_HOST": null,
  "NOMAD_TOKEN": null,
  "VAULT_TOKEN": null,
  "VAULT_URL": null,
  "TG_SUBAPP_PREFIX": "bot",
  "LEGACY_API_PORT": 9010,
  "TEAM_CLIENT_EAST_ADDR": null,
  "TEAM_CLIENT_WEST_ADDR": null,
  "TEAM_SERVERS_ADDR": null,
  "TEAM_GW_ADDR": null,
  "TEAM_CONSUL_SERVER_PORT": 8500,
  "TEAM_CONSUL_NOMAD_PORT": 4646,
  "TEAM_PUBLIC_DOMAIN": null,
  "TEAM_PRIVATE_DOMAIN": null,
  "TEAM_SUB_DOMAIN_GW": "gw",
  "TEAM_SUB_DOMAIN_CONSUL": "consul",
  "TEAM_SUB_DOMAIN_NOMAD": "nomad",
  "TEAM_SUB_DOMAIN_MINIO": "s3",
  "TEAM_SUB_DOMAIN_MINIO_API": "minio",
  "CADDY_CERTS_PATH": "/etc/caddy/certs"
}
```
You are able to use `TEAM Infra Tools` right after you are done with the `Vault Server`. 

It does not matter what you are going to do, any command of `TEAM Infra Tools` has the same call signature:
`team build docker -a <APP_NAME> -v <VAULT_TOKEN> -u <VAULT_URL> -b <ENVIRONMENT> -?*<ANY_OTHER_FLAGS>`

**Example:**
   This command will build python package from `dev` branch and will upload it into the `Gitlab PyPi registry`   

   `team build python -a team_main -v DaGeStAnSiLa -u https://team.cx -b dev`

### Available commands

1. Build - build any artifacts
   Sub commands:
      - python
      - docker
      - dind
      - debian
      - gateway

2. Deploy - deploy application or service
   Sub commands:
      - nomad
      - gateway
3. Certificate - work with domain TLS certs
   Sub commands:
      - update
4. Config - create configuration files
   Sub commands:
      - application
      - gateway
      - global
      - iptables
      - plugin
      - service
      - route
5. Install - install service
   Sub commands:
      - caddy
      - consul
      - minio
      - nomad

### CI/CD

CI/CD pipelines and configuration files are set up to be sure that all applications deployed the rigth way.
Set `APP_ENV` variable to let know `TEAM Tools` what environment you are at. If you are working with the
variables from the `loader` file, be sure that variable `APP_ENV` is the same as `git branch` you are at. 
`Datacenters` in clusters have names as `GitLab branches` and Events and Jobs are bind to the certain DC.

### TEAM Tool usage

**Navigate over repository**

The only rule for the repository is: 

__Each command finds a path in root tool directory with the same name as command. This rule is endless recursive.__
For example: You want to work with the sources of __build__ command, so you should navigate into the __build__ directory
and find there a driver you want being making with.
