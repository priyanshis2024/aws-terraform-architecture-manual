# IAM Role for Lambda
resource "aws_iam_role" "lambda_exec_role" {
  name = "${var.env}-lambda-exec-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "lambda_vpc_policy" {
  name = "${var.env}-lambda-vpc-policy"
  role = aws_iam_role.lambda_exec_role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:CreateNetworkInterface",
          "ec2:DescribeNetworkInterfaces",
          "ec2:DeleteNetworkInterface"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_exec_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# DynamoDB Table
resource "aws_dynamodb_table" "users" {
  name         = "${var.env}-users"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "userId"

  attribute {
    name = "userId"
    type = "S"
  }
}

# DynamoDB VPC Endpoint
resource "aws_vpc_endpoint" "dynamodb" {
  vpc_id            = var.vpc_id
  service_name      = "com.amazonaws.ap-southeast-2.dynamodb"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = var.route_table_ids # all route tables for your Lambda subnets
}

# dynamodb permissions
resource "aws_iam_role_policy" "lambda_dynamodb_policy" {
  name = "${var.env}-lambda-dynamodb-policy"
  role = aws_iam_role.lambda_exec_role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "dynamodb:PutItem",
          "dynamodb:GetItem",
          "dynamodb:UpdateItem",
          "dynamodb:Scan"
        ],
        Resource = aws_dynamodb_table.users.arn
      }
    ]
  })
}

# Lambda Packaging
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_dir  = "${path.module}/lambda_code"
  output_path = "${path.module}/lambda_zip/user_service.zip"
}

# Lambda Function
resource "aws_lambda_function" "user_service" {
  function_name = "${var.env}-user-service-lambda"
  role          = aws_iam_role.lambda_exec_role.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.11"
  filename      = data.archive_file.lambda_zip.output_path

  timeout = 900

  vpc_config {
    subnet_ids         = var.public_subnets
    security_group_ids = var.lambda_sg_ids
  }

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.users.name
    }
  }

  depends_on = [data.archive_file.lambda_zip]
}

# AppSync API with inline schema
resource "aws_appsync_graphql_api" "flashcards_api" {
  name                = "${var.env}-flashcards-api"
  authentication_type = "API_KEY"

  schema = <<EOF
type User {
  userId: ID!
  name: String!
  email: String!
}

type Query {
  getAllUsers: [User]
}

type Mutation {
  createUser(userId: ID!, name: String!, email: String!): User
}

schema {
  query: Query
  mutation: Mutation
}
EOF
}

# AppSync API Key
resource "aws_appsync_api_key" "flashcards_api_key" {
  api_id  = aws_appsync_graphql_api.flashcards_api.id
  expires = timeadd(timestamp(), "720h") # 30 days
}

# Create an IAM role for appsync
resource "aws_iam_role" "appsync_lambda_role" {
  name = "${var.env}-appsync-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "appsync.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# Attach policy to allow Lambda invocation
resource "aws_iam_role_policy" "appsync_lambda_policy" {
  name = "${var.env}-appsync-lambda-policy"
  role = aws_iam_role.appsync_lambda_role.id

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect   = "Allow",
        Action   = "lambda:InvokeFunction",
        Resource = aws_lambda_function.user_service.arn
      }
    ]
  })
}

# AppSync Data Source
resource "aws_appsync_datasource" "user_lambda_ds" {
  api_id = aws_appsync_graphql_api.flashcards_api.id
  name   = "UserLambdaDS"
  type   = "AWS_LAMBDA"

  lambda_config {
    function_arn = aws_lambda_function.user_service.arn
  }

  service_role_arn = aws_iam_role.appsync_lambda_role.arn
}

# AppSync Resolvers
resource "aws_appsync_resolver" "create_user" {
  api_id      = aws_appsync_graphql_api.flashcards_api.id
  type        = "Mutation"
  field       = "createUser"
  data_source = aws_appsync_datasource.user_lambda_ds.name

  depends_on = [aws_appsync_graphql_api.flashcards_api]
}

resource "aws_appsync_resolver" "get_users" {
  api_id      = aws_appsync_graphql_api.flashcards_api.id
  type        = "Query"
  field       = "getAllUsers"
  data_source = aws_appsync_datasource.user_lambda_ds.name

  depends_on = [aws_appsync_graphql_api.flashcards_api]
}