# Stunnel TLS proxy with Chrome Host Rules

## Pre-requisites
- webfsd   <- or any other simple webserver on plain HTTP
- stunnel  <- terminates TLS
- openssl or certbot  <- to generate TLS cert 

## Setup
```shell
# start a web server on port 3000
make webserver

# generate self-signed or certbot
make cert OR make certbot

# TLS proxy
make stunnel

# start Chrome in the hosts MAP mode
make chrome   
```

## References
* [Tunnel HTTPS to HTTP traffic and optionally inspect it](https://github.com/abbaspour/https-tunnel)