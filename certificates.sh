#!/bin/zsh

CERTS_FOLDER=certificates
rm -rf "$CERTS_FOLDER"
mkdir -p "$CERTS_FOLDER"

# Root CA
openssl genrsa -out "$CERTS_FOLDER"/root-ca.key 4096
openssl req -x509 -new -nodes -key "$CERTS_FOLDER"/root-ca.key -sha256 -days 1024 -out "$CERTS_FOLDER"/root-ca.pem -subj "/CN=Root CA"

# Intermediate CA
openssl genrsa -out "$CERTS_FOLDER"/intermediate-ca.key 4096
openssl req -new -sha256 -key "$CERTS_FOLDER"/intermediate-ca.key -subj "/CN=Intermediate CA" -out "$CERTS_FOLDER"/intermediate-ca.csr
CONFIG="
[ v3_intermediate_ca ]
subjectKeyIdentifier = hash
authorityKeyIdentifier = keyid:always,issuer
basicConstraints = critical, CA:true, pathlen:0
keyUsage = critical, digitalSignature, cRLSign, keyCertSign
"
openssl x509 -req -in "$CERTS_FOLDER"/intermediate-ca.csr -CA "$CERTS_FOLDER"/root-ca.pem -CAkey "$CERTS_FOLDER"/root-ca.key -CAcreateserial -out "$CERTS_FOLDER"/intermediate-ca.pem -days 500 -sha256 -extfile <(echo "$CONFIG") -extensions v3_intermediate_ca
openssl verify -verbose -CAfile "$CERTS_FOLDER"/root-ca.pem "$CERTS_FOLDER"/intermediate-ca.pem

# Localhost
openssl genrsa -out "$CERTS_FOLDER"/localhost.key 4096
openssl req -new -sha256 -key "$CERTS_FOLDER"/localhost.key -subj "/CN=localhost" -out "$CERTS_FOLDER"/localhost.csr
openssl x509 -req -extfile <(printf "subjectAltName=DNS:localhost") -in "$CERTS_FOLDER"/localhost.csr -CA "$CERTS_FOLDER"/intermediate-ca.pem -CAkey "$CERTS_FOLDER"/intermediate-ca.key -CAcreateserial -out "$CERTS_FOLDER"/localhost.pem -days 500 -sha256

cat "$CERTS_FOLDER"/intermediate-ca.pem "$CERTS_FOLDER"/root-ca.pem > "$CERTS_FOLDER"/intermediate-ca-root-ca.pem
openssl verify -verbose -CAfile <(cat "$CERTS_FOLDER"/intermediate-ca-root-ca.pem) "$CERTS_FOLDER"/localhost.pem

cat "$CERTS_FOLDER"/localhost.pem "$CERTS_FOLDER"/intermediate-ca.pem > "$CERTS_FOLDER"/localhost-intermediate-ca.pem
cat "$CERTS_FOLDER"/localhost.pem "$CERTS_FOLDER"/intermediate-ca.pem "$CERTS_FOLDER"/root-ca.pem > "$CERTS_FOLDER"/localhost-intermediate-ca-root-ca.pem