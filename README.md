## AI Gateway Templates
This repository has a series of templates for common AI models & tools.

### Prerequsites
In order to use these templates, you need to have the [aft](https://github.com/apigee/apigee-templater) tool installed and these Apigee Data Collectors created. You can run the **initialize.sh** script to install and configure Apigee.

```sh
source ./initialize.sh
```

### Deploy
Use these instructions to deploy the proxies from the different model providers.

#### Google Cloud Gemini
Deploy proxies for the Google Cloud Model Garden Gemini models.
```sh
aft -i ./templates/models-googlecloud-gemini.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
aft -i ./templates/models-googlecloud-gemini-eu.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
aft -i ./templates/models-googlecloud-gemini-us.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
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
