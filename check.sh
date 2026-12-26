#!/bin/bash
days=${1:-30}
if openssl x509 -in server.crt -noout -checkend $((days*86400)); then
  echo "OK: more than $days days left"
else
  echo "WARNING: expires within $days days"
fi
