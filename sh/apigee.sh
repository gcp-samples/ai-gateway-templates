echo "GOOGLE_CLOUD_PROJECT: $GOOGLE_CLOUD_PROJECT"
export APIGEE_ENVIRONMENT=$(apigeecli environments list -o $GOOGLE_CLOUD_PROJECT --default-token | jq --raw-output '.[0]')
echo "APIGEE_ENVIRONMENT: $APIGEE_ENVIRONMENT"
export APIGEE_HOST=$(apigeecli envgroups list -o $GOOGLE_CLOUD_PROJECT --default-token | jq --raw-output '.environmentGroups[0].hostnames[-1]')
echo "APIGEE_HOST: $APIGEE_HOST"
export API_KEY=$(curl "https://apigee.googleapis.com/v1/organizations/$GOOGLE_CLOUD_PROJECT/developers/test@example.com/apps/AI%20App" -H "Authorization: Bearer $(gcloud auth application-default print-access-token)" | jq --raw-output '.credentials[0].consumerKey')
echo "API_KEY: $API_KEY"
