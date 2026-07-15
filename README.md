## AI Gateway Templates
This repository has a series of templates for common AI models & tools.

### Prerequsites
In order to use these templates, you need to have the [aft](https://github.com/apigee/apigee-templater) tool installed, either Apigee X or Hybrid provisioned, and these Apigee Data Collectors created. You can run these commands to initialize.

```sh
# Set environment variables
GOOGLE_CLOUD_PROJECT=your-project-id
APIGEE_ENVIRONMENT=your-apigee-env

# Install aft
npm i apigee-templater -g

# Initialize Apigee AI Data Collectors
cd tf
source ../sh/tfclean.sh
terraform init
terraform apply -var="project_id=$GOOGLE_CLOUD_PROJECT"
cd ..
```

### Deploy
Use these instructions to deploy the proxies from the different model providers.

#### LLM Router
This template routes between all models at the common **/llm** path.
```sh
aft -i ./templates/models-all.yaml -o $GOOGLE_CLOUD_PROJECT:LLM-Router:$APIGEE_ENVIRONMENT
```

#### Google Cloud Gemini
Deploy proxies for the Google Cloud Model Garden Gemini models.
```sh
aft -i ./templates/models-googlecloud-gemini.yaml -o $GOOGLE_CLOUD_PROJECT:LLM-Gemini:$APIGEE_ENVIRONMENT
aft -i ./templates/models-googlecloud-gemini-eu.yaml -o $GOOGLE_CLOUD_PROJECT:LLM-Anthropic:$APIGEE_ENVIRONMENT
aft -i ./templates/models-googlecloud-gemini-us.yaml -o $GOOGLE_CLOUD_PROJECT:LLM-OpenAI:$APIGEE_ENVIRONMENT
```

### Anthropic
Deploy proxies for Anthropic native models.
```bash
aft -i ./templates/models-anthropic.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
```

## OpenAI
```bash
aft -i ./templates/models-openai.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
```
