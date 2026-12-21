use std::{env, fs, sync::Arc};
use ureq::{
    Agent,
    config::Config,
    tls::{Certificate, RootCerts, TlsConfig},
};

#[tokio::main]
async fn main() {
    let args = env::args().skip(1).collect::<Vec<String>>();
    let host = args.get(0).unwrap();
    let certificate_authority_path = args.get(1);

    let agent = match certificate_authority_path {
        Some(certificate_authority_path) => {
            let certificate = Certificate::from_pem(
                fs::read_to_string(certificate_authority_path)
                    .unwrap()
                    .as_bytes(),
            )
            .unwrap();
            let config = Config::builder()
                .tls_config(
                    TlsConfig::builder()
                        .root_certs(RootCerts::Specific(Arc::new(vec![certificate])))
                        .build(),
                )
                .build();
            Agent::new_with_config(config)
        }
        None => Agent::new_with_defaults(),
    };
    let code = agent
        .get(host)
        .call()
        .map_or("000".to_string(), |res| res.status().as_u16().to_string());
    println!("{}", code);
}
