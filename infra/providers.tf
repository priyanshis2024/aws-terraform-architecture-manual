# Default provider (ap-south-1)
provider "aws" {
  profile = var.aws_profile
  region  = var.ap_south_aws_region
}

# provider for us-east-1
provider "aws" {
  alias   = "us-east-1"
  profile = var.aws_profile
  region  = var.us_east_aws_region
}

# provider for the ap-southeast-2
provider "aws" {
  alias   = "ap-southeast-2"
  profile = var.aws_profile
  region  = var.ap_southeast_aws_region
}
