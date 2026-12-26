# Mini Certificate Authority Lab

A practice PKI built with OpenSSL on Ubuntu 22.04.

## Steps
1. Created a root CA (encrypted private key, self-signed certificate)
2. Created a server key and a certificate signing request (CSR)
3. Signed the server certificate with Subject Alternative Names
4. Served it over TLS with `openssl s_server`

## Tests
| Test | Result |
|---|---|
| Client without the CA certificate | Rejected |
| Client with the CA certificate | Trusted |
| Wrong hostname (`localhost`) | Rejected |
| Date simulated 2 years ahead | Expired |

## Expiry check
With `server.crt` in the same folder:

```bash
bash check.sh        # warns within 30 days
bash check.sh 400    # warns within 400 days
```

Private keys are not included in this repository.
