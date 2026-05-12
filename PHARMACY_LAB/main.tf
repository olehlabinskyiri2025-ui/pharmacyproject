
module "table_medicines" {
  source  = "./modules/dynamodb"
  context = module.glabel.context
  name    = "medicines"
}

module "table_pharmacists" {
  source  = "./modules/dynamodb"
  context = module.glabel.context
  name    = "pharmacists"
}


module "lambda_role" {
  source  = "./modules/iam"
  context = module.glabel.context
  name    = "lambda-role"
  dynamodb_table_arns = [
    module.table_medicines.table_arn,
    module.table_pharmacists.table_arn
  ]
}


data "archive_file" "get_all_medicines" {
  type        = "zip"
  source_file = "${path.module}/builds/get-all-medicines.js"
  output_path = "${path.module}/builds/get-all-medicines.zip"
}

data "archive_file" "get_medicine" {
  type        = "zip"
  source_file = "${path.module}/builds/get-medicine-by-id.js"
  output_path = "${path.module}/builds/get-medicine.zip"
}

data "archive_file" "get_all_pharmacists" {
  type        = "zip"
  source_file = "${path.module}/builds/get-all-pharmacists.js"
  output_path = "${path.module}/builds/get-all-pharmacists.zip"
}

data "archive_file" "create_medicine" {
  type        = "zip"
  source_file = "${path.module}/builds/create-medicine.js"
  output_path = "${path.module}/builds/create-medicine.zip"
}

data "archive_file" "create_pharmacist" {
  type        = "zip"
  source_file = "${path.module}/builds/create-pharmacist.js"
  output_path = "${path.module}/builds/create-pharmacist.zip"
}

data "archive_file" "update_medicine" {
  type        = "zip"
  source_file = "${path.module}/builds/update-medicine.js"
  output_path = "${path.module}/builds/update-medicine.zip"
}

data "archive_file" "delete_medicine" {
  type        = "zip"
  source_file = "${path.module}/builds/delete-medicine.js"
  output_path = "${path.module}/builds/delete-medicine.zip"
}

data "archive_file" "update_pharmacist" {
  type        = "zip"
  source_file = "${path.module}/builds/update-pharmacist.js"
  output_path = "${path.module}/builds/update-pharmacist.zip"
}

data "archive_file" "delete_pharmacist" {
  type        = "zip"
  source_file = "${path.module}/builds/delete-pharmacist.js"
  output_path = "${path.module}/builds/delete-pharmacist.zip"
}


module "lambda_get_all_medicines" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-get-all-medicines"
  handler          = "get-all-medicines.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.get_all_medicines.output_path
  source_code_hash = data.archive_file.get_all_medicines.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_medicines.table_name
  }
}

module "lambda_get_medicine" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-get-medicine-by-id"
  handler          = "get-medicine-by-id.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.get_medicine.output_path
  source_code_hash = data.archive_file.get_medicine.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_medicines.table_name
  }
}

module "lambda_get_all_pharmacists" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-get-all-pharmacists"
  handler          = "get-all-pharmacists.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.get_all_pharmacists.output_path
  source_code_hash = data.archive_file.get_all_pharmacists.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_pharmacists.table_name
  }
}

module "lambda_create_medicine" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-create-medicine"
  handler          = "create-medicine.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.create_medicine.output_path
  source_code_hash = data.archive_file.create_medicine.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_medicines.table_name
  }
}

module "lambda_create_pharmacist" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-create-pharmacist"
  handler          = "create-pharmacist.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.create_pharmacist.output_path
  source_code_hash = data.archive_file.create_pharmacist.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_pharmacists.table_name
  }
}

module "lambda_update_medicine" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-update-medicine"
  handler          = "update-medicine.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.update_medicine.output_path
  source_code_hash = data.archive_file.update_medicine.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_medicines.table_name
  }
}

module "lambda_delete_medicine" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-delete-medicine"
  handler          = "delete-medicine.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.delete_medicine.output_path
  source_code_hash = data.archive_file.delete_medicine.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_medicines.table_name
  }
}

module "lambda_update_pharmacist" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-update-pharmacist"
  handler          = "update-pharmacist.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.update_pharmacist.output_path
  source_code_hash = data.archive_file.update_pharmacist.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_pharmacists.table_name
  }
}

module "lambda_delete_pharmacist" {
  source           = "./modules/lambda"
  function_name    = "${module.glabel.id}-delete-pharmacist"
  handler          = "delete-pharmacist.handler"
  role_arn         = module.lambda_role.role_arn
  filename         = data.archive_file.delete_pharmacist.output_path
  source_code_hash = data.archive_file.delete_pharmacist.output_base64sha256
  environment_variables = {
    TABLE_NAME = module.table_pharmacists.table_name
  }
}


resource "aws_api_gateway_rest_api" "pharmacy_api" {
  name        = "${module.glabel.id}-api"
  description = "Pharmacy Lab API"
}


resource "aws_api_gateway_resource" "medicines" {
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  parent_id   = aws_api_gateway_rest_api.pharmacy_api.root_resource_id
  path_part   = "medicines"
}

resource "aws_api_gateway_method" "get_medicines" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.medicines.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_medicines" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.medicines.id
  http_method             = aws_api_gateway_method.get_medicines.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_get_all_medicines.invoke_arn
}

resource "aws_api_gateway_method" "post_medicines" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.medicines.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "post_medicines" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.medicines.id
  http_method             = aws_api_gateway_method.post_medicines.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_create_medicine.invoke_arn
}


resource "aws_api_gateway_resource" "medicine_id" {
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  parent_id   = aws_api_gateway_resource.medicines.id
  path_part   = "{id}"
}

resource "aws_api_gateway_method" "get_medicine" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.medicine_id.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_medicine" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.medicine_id.id
  http_method             = aws_api_gateway_method.get_medicine.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_get_medicine.invoke_arn
}

resource "aws_api_gateway_method" "put_medicine" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.medicine_id.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "put_medicine" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.medicine_id.id
  http_method             = aws_api_gateway_method.put_medicine.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_update_medicine.invoke_arn
}

resource "aws_api_gateway_method" "delete_medicine" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.medicine_id.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "delete_medicine" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.medicine_id.id
  http_method             = aws_api_gateway_method.delete_medicine.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_delete_medicine.invoke_arn
}


resource "aws_api_gateway_resource" "pharmacists" {
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  parent_id   = aws_api_gateway_rest_api.pharmacy_api.root_resource_id
  path_part   = "pharmacists"
}

resource "aws_api_gateway_method" "get_pharmacists" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.pharmacists.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_pharmacists" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.pharmacists.id
  http_method             = aws_api_gateway_method.get_pharmacists.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_get_all_pharmacists.invoke_arn
}

resource "aws_api_gateway_method" "post_pharmacists" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.pharmacists.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "post_pharmacists" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.pharmacists.id
  http_method             = aws_api_gateway_method.post_pharmacists.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_create_pharmacist.invoke_arn
}


resource "aws_api_gateway_resource" "pharmacist_id" {
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  parent_id   = aws_api_gateway_resource.pharmacists.id
  path_part   = "{id}"
}

resource "aws_api_gateway_method" "put_pharmacist" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.pharmacist_id.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "put_pharmacist" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.pharmacist_id.id
  http_method             = aws_api_gateway_method.put_pharmacist.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_update_pharmacist.invoke_arn
}

resource "aws_api_gateway_method" "delete_pharmacist" {
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id   = aws_api_gateway_resource.pharmacist_id.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "delete_pharmacist" {
  rest_api_id             = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id             = aws_api_gateway_resource.pharmacist_id.id
  http_method             = aws_api_gateway_method.delete_pharmacist.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = module.lambda_delete_pharmacist.invoke_arn
}


module "cors_medicines" {
  source      = "./modules/cors"
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id = aws_api_gateway_resource.medicines.id
}

module "cors_medicine_id" {
  source      = "./modules/cors"
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id = aws_api_gateway_resource.medicine_id.id
}

module "cors_pharmacists" {
  source      = "./modules/cors"
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id = aws_api_gateway_resource.pharmacists.id
}

module "cors_pharmacist_id" {
  source      = "./modules/cors"
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id
  resource_id = aws_api_gateway_resource.pharmacist_id.id
}


resource "aws_api_gateway_deployment" "pharmacy_api" {
  rest_api_id = aws_api_gateway_rest_api.pharmacy_api.id

  depends_on = [
    aws_api_gateway_integration.get_medicines,
    aws_api_gateway_integration.post_medicines,
    aws_api_gateway_integration.get_medicine,
    aws_api_gateway_integration.put_medicine,
    aws_api_gateway_integration.delete_medicine,
    aws_api_gateway_integration.get_pharmacists,
    aws_api_gateway_integration.post_pharmacists,
    aws_api_gateway_integration.put_pharmacist,
    aws_api_gateway_integration.delete_pharmacist,
    module.cors_medicines,
    module.cors_medicine_id,
    module.cors_pharmacists,
    module.cors_pharmacist_id
  ]

  triggers = {
    redeployment = timestamp()
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "pharmacy_api" {
  deployment_id = aws_api_gateway_deployment.pharmacy_api.id
  rest_api_id   = aws_api_gateway_rest_api.pharmacy_api.id
  stage_name    = var.stage
}


resource "aws_lambda_permission" "apigw_get_medicines" {
  statement_id  = "AllowExecutionFromAPIGateway-get-medicines"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_get_all_medicines.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_get_medicine" {
  statement_id  = "AllowExecutionFromAPIGateway-get-medicine-by-id"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_get_medicine.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_get_pharmacists" {
  statement_id  = "AllowExecutionFromAPIGateway-get-pharmacists"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_get_all_pharmacists.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_create_medicine" {
  statement_id  = "AllowExecutionFromAPIGateway-create-medicine"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_create_medicine.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_create_pharmacist" {
  statement_id  = "AllowExecutionFromAPIGateway-create-pharmacist"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_create_pharmacist.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_update_medicine" {
  statement_id  = "AllowExecutionFromAPIGateway-update-medicine"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_update_medicine.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_delete_medicine" {
  statement_id  = "AllowExecutionFromAPIGateway-delete-medicine"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_delete_medicine.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_update_pharmacist" {
  statement_id  = "AllowExecutionFromAPIGateway-update-pharmacist"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_update_pharmacist.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_delete_pharmacist" {
  statement_id  = "AllowExecutionFromAPIGateway-delete-pharmacist"
  action        = "lambda:InvokeFunction"
  function_name = module.lambda_delete_pharmacist.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.pharmacy_api.execution_arn}/*/*"
}
