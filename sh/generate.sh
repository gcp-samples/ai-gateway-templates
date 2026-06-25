# install aft, if not already installed
if ! aft -v 2>/dev/null | grep -q "Apigee Feature Templater"; then
  npm i apigee-templater -g
fi

# generate templates for google cloud model garden models
# gemini global
aft -n models-googlecloud-gemini -i ai-proxy-googlecloud -o ./templates/models-googlecloud-gemini.yaml -f feature -p "ModelBasePath=/gemini,AllowedModelPatterns=gemini,FailoverModel=gemini-flash-latest"
# gemini eu
aft -i ai-proxy-googlecloud -o ./templates/models-googlecloud-gemini-eu.yaml -f feature -p "ModelBasePath=/eu/gemini,TargetUrl=https://aiplatform.eu.rep.googleapis.com,AllowedModelPatterns=gemini,FailoverModel=gemini-flash-latest"
# gemini us
aft -i ai-proxy-googlecloud -o ./templates/models-googlecloud-gemini-us.yaml -f feature -p "ModelBasePath=/us/gemini,TargetUrl=https://aiplatform.us.rep.googleapis.com,AllowedModelPatterns=gemini,FailoverModel=gemini-flash-latest"
# anthropic global
aft -i ai-proxy-googlecloud -o ./templates/models-googlecloud-anthropic.yaml -f feature -p "ModelBasePath=/gcp/anthropic,AllowedModelPatterns=claude,FailoverModel=claude-haiku-4-5"
# qwen global
aft -i ai-proxy-googlecloud -o ./templates/models-googlecloud-qwen.yaml -f feature -p "ModelBasePath=/qwen,AllowedModelPatterns=qwen,FailoverModel=qwen3-235b-a22b-instruct-2507-maas"
# deepseek global
aft -i ai-proxy-googlecloud -o ./templates/models-googlecloud-deepseek.yaml -f feature -p "ModelBasePath=/deepseek,AllowedModelPatterns=deepseek,FailoverModel=deepseek-v3.1-maas"

# generate proxy for anthropic native models
aft -i ai-proxy -o ./templates/models-anthropic.yaml -f feature -p "ModelBasePath=/anthropic,TargetUrl=https://api.anthropic.com,AllowedModelPatterns=claude,FailoverModel=claude-haiku-4-5"

# generate proxy for openai native models
aft -i ai-proxy -o ./templates/models-openai.yaml -f feature -p "ModelBasePath=/openai,TargetUrl=https://api.openai.com,AllowedModelPatterns=gpt,FailoverModel=gpt-5.4-nano"