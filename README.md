TLS: NGINX with a Custom Certificate Authority (CA)
===

A project to compare the behaviour of different technologies and libraries/tools around trust chains.

See [results.html](results.html) for a summary.

Build
-

- Checkout the code
- Generate the trust chain: `./certificates.sh`
- Build the various test beds:
  - Java: `(cd java && mvn clean install)`
  - Node: `(cd node && npm i)`
  - Python: `(cd python && pip3 install -r requirements.txt)`
  - Rust: `(cd rust/reqwest && cargo build) && (cd rust/ureq && cargo build)` 

Run
-

- Run NGINX: `./nginx.sh`
- Run the several test beds:
  - curl: `./curl.sh`
  - Java: `./java.sh`
  - Node: `./node.sh`
  - Python: `./python.sh`
  - Rust: `./rust-reqwest.sh && ./rust-ureq.sh`