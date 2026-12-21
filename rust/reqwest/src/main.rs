use reqwest::{Certificate, Client};
use std::{env, fs};

#[tokio::main]
async fn main() {
    let args = env::args().skip(1).collect::<Vec<String>>();
    let host = args.get(0).unwrap();
    let certificate_authority_path = args.get(1);

    let client = match certificate_authority_path {
        Some(certificate_authority_path) => {
            let certificate = Certificate::from_pem(
                fs::read_to_string(certificate_authority_path)
                    .unwrap()
                    .as_bytes(),
            )
            .unwrap();
            Client::builder()
                .tls_certs_only(vec![certificate])
                .build()
                .unwrap()
        }
        None => Client::new(),
    };

    let request = client.get(host).build().unwrap();
    let code = client
        .execute(request)
        .await
        .map_or("000".to_string(), |res| res.status().as_u16().to_string());
    println!("{}", code);
}
