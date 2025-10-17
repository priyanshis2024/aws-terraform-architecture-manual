resource "tls_private_key" "example" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "tls_self_signed_cert" "example" {
  private_key_pem = tls_private_key.example.private_key_pem

  validity_period_hours = 8760
  early_renewal_hours   = 168

  allowed_uses = [
    "key_encipherment",
    "digital_signature",
    "server_auth"
  ]

  subject {
    common_name  = "localhost"
    organization = "Test"
  }
}


resource "aws_acm_certificate" "self_signed" {
  private_key       = tls_private_key.example.private_key_pem
  certificate_body  = tls_self_signed_cert.example.cert_pem
  certificate_chain = tls_self_signed_cert.example.cert_pem
}
