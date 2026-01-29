#!/bin/bash

ACTIVE_ENV=$(cat active_env.txt)
NEW_ENV="green"

if [ "$ACTIVE_ENV" == "green" ]; then
  NEW_ENV="blue"
fi

echo "Deploying to $NEW_ENV environment"

docker build -t app:$NEW_ENV ./app
docker run -d -p 8080:8080 app:$NEW_ENV

./deploy/health_check.sh http://localhost:8080

if [ $? -eq 0 ]; then
  echo "$NEW_ENV" > active_env.txt
  echo "Deployment successful, traffic switched"
else
  echo "Deployment failed, rolling back"
  exit 1
fi

