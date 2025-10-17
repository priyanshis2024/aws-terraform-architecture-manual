variable "env" {
  description = "The environment for the EC2 instance"
  type        = string
}

variable "user_pool_name" {
  description = "Name of the Cognito User Pool"
  type        = string
}

variable "client_name" {
  description = "Name of the Cognito User Pool Client"
  type        = string
}

variable "domain_prefix" {
  description = "Domain prefix for Cognito hosted UI"
  type        = string
}

variable "is_uppercase" {
  description = "Flag for the uppercase letters"
  type        = bool
}

variable "is_lowercase" {
  description = "Flag for the uppercase letters"
  type        = bool
}

variable "is_numbers" {
  description = "Flag for the numbers"
  type        = bool
}

variable "is_symbols" {
  description = "Flag for the symbols"
  type        = bool
}

variable "password_length" {
  description = "Length on the password"
  type        = number
}

variable "signup_parameter_1" {
  description = "Sign up parameters"
  type        = string
}

variable "signup_parameter_2" {
  description = "Sign up parameters"
  type        = string
}

variable "is_parameter_1_required" {
  description = "Flag for the paramter 1 requirement"
  type        = bool
}

variable "is_parameter_2_required" {
  description = "Flag for the paramter 2 requirement"
  type        = bool
}

variable "is_parameter_1_mutable" {
  description = "Flag for the paramter 1 mutablity"
  type        = bool
}

variable "is_parameter_2_mutable" {
  description = "Flag for the paramter 2 mutablity"
  type        = bool
}

variable "auto_verified_attributes" {
  description = "Auto verified attributes"
  type        = list(string)
}

variable "callback_urls" {
  description = "Callback URLs"
  type        = list(string)
}

variable "logout_urls" {
  description = "Logout URLs"
  type        = list(string)
}