#!/bin/bash

# Navigate to the script's directory (instead of hardcoded path)
cd "$(dirname "$0")" || exit 1

# Try to get prefix from Terraform state, fallback to default
PREFIX=$(terraform state pull 2>/dev/null | jq -r '.resources[] | select(.type=="aws_api_gateway_rest_api" and .name=="pharmacy_api") | .instances[0].attributes.name' | sed 's/-api//')
if [ -z "$PREFIX" ] || [ "$PREFIX" == "null" ]; then
    PREFIX="uni-dev-pharmacy"
fi

echo "=========================================="
echo "Using Lambda Prefix: $PREFIX"
echo "=========================================="

invoke_lambda() {
  local func_name=$1
  local payload=$2
  
  echo ">>> Invoking: $func_name"
  
  LAST_PAYLOAD=$(aws lambda invoke \
    --function-name "$func_name" \
    --region "eu-central-1" \
    --cli-binary-format raw-in-base64-out \
    --payload "$payload" \
    /dev/stdout)
    
  echo "Response Body:"
  
  echo "$LAST_PAYLOAD" | jq -r 'select(.body != null) | .body | fromjson?' 2>/dev/null || echo "$LAST_PAYLOAD"
  echo -e "\n------------------------------------------\n"
}


echo "--- 1. POST Pharmacist ---"
PAYLOAD_PHARMA_POST='{"body": "{\"firstName\": \"Dr.\", \"lastName\": \"House\"}"}'
invoke_lambda "${PREFIX}-create-pharmacist" "$PAYLOAD_PHARMA_POST"


PHARMA_ID=$(echo "$LAST_PAYLOAD" | jq -r 'select(.body != null) | .body | fromjson | .id' 2>/dev/null)
if [ -z "$PHARMA_ID" ] || [ "$PHARMA_ID" == "null" ]; then
    PHARMA_ID=$(echo "$LAST_PAYLOAD" | grep -o '\"id\":\"[^\"]*' | head -1 | awk -F'\"' '{print $4}')
fi
echo "Extracted Pharmacist ID: $PHARMA_ID"
echo ""


echo "--- 2. POST Medicine ---"
PAYLOAD_MED_POST='{"body": "{\"title\": \"Vicodin\", \"pharmacistId\": \"'"$PHARMA_ID"'\", \"dosage\": \"5mg\", \"category\": \"Painkiller\"}"}'
invoke_lambda "${PREFIX}-create-medicine" "$PAYLOAD_MED_POST"


MED_ID=$(echo "$LAST_PAYLOAD" | jq -r 'select(.body != null) | .body | fromjson | .id' 2>/dev/null)
if [ -z "$MED_ID" ] || [ "$MED_ID" == "null" ]; then
    MED_ID=$(echo "$LAST_PAYLOAD" | grep -o '\"id\":\"[^\"]*' | head -1 | awk -F'\"' '{print $4}')
fi
echo "Extracted Medicine ID: $MED_ID"
echo ""


echo "--- 3. GET all medicines ---"
invoke_lambda "${PREFIX}-get-all-medicines" "{}"


echo "--- 4. GET specific medicine ---"
invoke_lambda "${PREFIX}-get-medicine-by-id" '{"pathParameters": {"id": "'"$MED_ID"'"}}'


echo "--- 5. GET all pharmacists ---"
invoke_lambda "${PREFIX}-get-all-pharmacists" "{}"


echo "--- 6. PUT pharmacist ---"
invoke_lambda "${PREFIX}-update-pharmacist" '{"pathParameters": {"id": "'"$PHARMA_ID"'"}, "body": "{\"firstName\": \"Dr. Gregory\"}"}'


echo "--- 7. PUT medicine ---"
invoke_lambda "${PREFIX}-update-medicine" '{"pathParameters": {"id": "'"$MED_ID"'"}, "body": "{\"dosage\": \"10mg\"}"}'


echo "--- 8. DELETE medicine ---"
invoke_lambda "${PREFIX}-delete-medicine" '{"pathParameters": {"id": "'"$MED_ID"'"}}'


echo "--- 9. DELETE pharmacist ---"
invoke_lambda "${PREFIX}-delete-pharmacist" '{"pathParameters": {"id": "'"$PHARMA_ID"'"}}'

