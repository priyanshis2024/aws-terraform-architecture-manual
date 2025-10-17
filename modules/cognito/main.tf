resource "aws_cognito_user_pool" "user_pool" {
  name = "${var.env}-${var.user_pool_name}"

  password_policy {
    minimum_length    = var.password_length
    require_uppercase = var.is_uppercase
    require_lowercase = var.is_lowercase
    require_numbers   = var.is_numbers
    require_symbols   = var.is_symbols
  }

  auto_verified_attributes = var.auto_verified_attributes

  # email is a required attribute for sign-up
  schema {
    attribute_data_type = "String"
    name                = var.signup_parameter_1
    required            = var.is_parameter_1_required
    mutable             = var.is_parameter_1_mutable
    string_attribute_constraints {
      min_length = 5
      max_length = 50
    }
  }
  # phone_number is optional
  schema {
    attribute_data_type = "String"
    name                = var.signup_parameter_2
    required            = var.is_parameter_2_required
    mutable             = var.is_parameter_2_mutable
  }

  tags = {
    Name = "${var.env}-${var.user_pool_name}"
  }
}

resource "aws_cognito_user_pool_client" "user_pool_client" {
  name         = var.client_name
  user_pool_id = aws_cognito_user_pool.user_pool.id

  explicit_auth_flows = [
    "ALLOW_USER_PASSWORD_AUTH",
    "ALLOW_REFRESH_TOKEN_AUTH",
    "ALLOW_USER_SRP_AUTH"
  ]

  generate_secret = false

  callback_urls = var.callback_urls
  logout_urls   = var.logout_urls
}

resource "aws_cognito_user_pool_domain" "user_pool_domain" {
  domain       = var.domain_prefix
  user_pool_id = aws_cognito_user_pool.user_pool.id
}
