## AI Gateway Templates
This repository has a series of templates for common AI models & tools.

### Prerequsites
In order to use these templates, you need to have the [aft](https://github.com/apigee/apigee-templater) tool installed and these Apigee Data Collectors created. You can run the **initialize.sh** script to install and configure Apigee.

```sh
source ./initialize.sh
```

### Deploy
Use these instructions to deploy the proxies from the different model providers.

#### Gemini
```sh
aft -i models-googlecloud-gemini.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
aft -i models-googlecloud-gemini-eu.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
aft -i models-googlecloud-gemini-us.yaml -o $GOOGLE_CLOUD_PROJECT:$APIGEE_ENVIRONMENT
```
