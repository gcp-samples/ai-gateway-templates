if [ -f ".env" ]; then
  source .env
fi

read -e -i "$GOOGLE_CLOUD_PROJECT" -p "Enter your Google Cloud Project Id: " GOOGLE_CLOUD_PROJECT
read -e -i "$GOOGLE_CLOUD_LOCATION" -p "Enter your Google Cloud Region: " GOOGLE_CLOUD_LOCATION

echo "Saving $GOOGLE_CLOUD_PROJECT and $GOOGLE_CLOUD_LOCATION..."

echo "export GOOGLE_CLOUD_PROJECT=$GOOGLE_CLOUD_PROJECT" > .env
echo "export GOOGLE_CLOUD_LOCATION=$GOOGLE_CLOUD_LOCATION" >> .env

source .env

# install aft, if not already installed
if ! aft -v 2>/dev/null | grep -q "Apigee Feature Templater"; then
  npm i apigee-templater -g
fi

# create apigee data collectors
# dc_ai_model
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_model", "description": "Model name", "type": "STRING"}'
# dc_ai_cost_center
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_cost_center", "description": "Model cost center", "type": "STRING"}'
# dc_ai_total_token_count
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_total_token_count", "description": "Total token count", "type": "INTEGER"}'
# dc_ai_prompt_token_count
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_prompt_token_count", "description": "Prompt token count", "type": "INTEGER"}'
# dc_ai_response_token_count
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_response_token_count", "description": "Response token count", "type": "INTEGER"}'
# dc_ai_response_type
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_response_type", "description": "Model response type", "type": "STRING"}'
# dc_ai_time_first_token
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_ai_time_first_token", "description": "Time to first token (ms)", "type": "INTEGER"}'
# dc_request_cost
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_request_cost", "description": "The cost of the request data.", "type": "FLOAT"}'
# dc_response_cost
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_response_cost", "description": "The cost of the response data.", "type": "FLOAT"}'
# dc_total_cost
curl -X POST "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/datacollectors" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" -H 'Content-Type: application/json; charset=utf-8' \
-d '{"name": "dc_total_cost", "description": "The total cost for the call.", "type": "FLOAT"}'
