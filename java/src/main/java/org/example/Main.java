package org.example;

import javax.net.ssl.SSLContext;
import javax.net.ssl.TrustManagerFactory;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.KeyManagementException;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;

public class Main {
    static void main(final String[] args) throws NoSuchAlgorithmException, CertificateException, KeyStoreException, IOException, KeyManagementException {
        final var host = args[0];
        final var certificateAuthorityPath = args.length > 1 ? args[1] : null;

        final SSLContext sslContext;

        if (certificateAuthorityPath == null) {
            sslContext = SSLContext.getDefault();
        } else {
            sslContext = SSLContext.getInstance("TLS");

            final var trustManagerFactory = TrustManagerFactory.getInstance(TrustManagerFactory.getDefaultAlgorithm());
            final var certificateFactory = CertificateFactory.getInstance("X.509");
            final var bytes = Files.readAllBytes(Path.of(certificateAuthorityPath));
            final var byteArrayInputStream = new ByteArrayInputStream(bytes);
            final var certificate = (X509Certificate) certificateFactory.generateCertificate(byteArrayInputStream);
            final var trustStore = KeyStore.getInstance(KeyStore.getDefaultType());
            trustStore.load(null, null);
            trustStore.setCertificateEntry("server", certificate);
            trustManagerFactory.init(trustStore);
            final var trustManagers = trustManagerFactory.getTrustManagers();
            sslContext.init(null, trustManagers, null);
        }

        try (final var httpClient = HttpClient.newBuilder()
                .sslContext(sslContext)
                .build()) {
            final var uri = URI.create(host);
            final var httpRequest = HttpRequest.newBuilder()
                    .uri(uri)
                    .GET()
                    .build();
            final var httpResponse = httpClient.send(httpRequest, HttpResponse.BodyHandlers.discarding());
            final var statusCode = httpResponse.statusCode();
            System.out.println(statusCode);
        } catch (final Exception e) {
            System.out.println("000");
        }
    }
}
