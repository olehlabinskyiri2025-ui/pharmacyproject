#!/bin/bash


cd "$(dirname "$0")" || exit 1


MEDICINES_URL=$(terraform output -raw medicines_endpoint)
PHARMACISTS_URL=$(terraform output -raw pharmacists_endpoint)


PHARMA_RESP=$(curl -s -X POST -H "Content-Type: application/json" -d '{"firstName": "Dr.", "lastName": "House"}' "$PHARMACISTS_URL")
echo "$PHARMA_RESP"
PHARMA_ID=$(echo "$PHARMA_RESP" | grep -o '"id":"[^"]*' | cut -d'"' -f4)


MED_RESP=$(curl -s -X POST -H "Content-Type: application/json" -d "{\"title\": \"Vicodin\", \"pharmacistId\": \"$PHARMA_ID\", \"dosage\": \"5mg\", \"category\": \"Painkiller\"}" "$MEDICINES_URL")
echo "$MED_RESP"
MED_ID=$(echo "$MED_RESP" | grep -o '"id":"[^"]*' | cut -d'"' -f4)


curl -s -X GET "$MEDICINES_URL"
echo "\n"


curl -s -X GET "$MEDICINES_URL/$MED_ID"
echo "\n"


curl -s -X GET "$PHARMACISTS_URL"
echo "\n"


curl -s -X PUT -H "Content-Type: application/json" -d '{"firstName": "Dr. Gregory"}' "$PHARMACISTS_URL/$PHARMA_ID"
echo "\n"


curl -s -X PUT -H "Content-Type: application/json" -d '{"dosage": "10mg"}' "$MEDICINES_URL/$MED_ID"
echo "\n"

curl -s -X DELETE "$MEDICINES_URL/$MED_ID"
echo "\n"


curl -s -X DELETE "$PHARMACISTS_URL/$PHARMA_ID"
echo "\n"
