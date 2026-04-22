#!/bin/bash

# Configuration
APP_NAME="my-web-app"
EXTERNAL_PORT=8080
INTERNAL_PORT=5000
REMOTE_NAME="dokku"
REMOTE_URL="dokku@localhost:$APP_NAME"

echo "-----------------------------------------------"
echo "Deploying $APP_NAME to Dokku..."
echo "-----------------------------------------------"

# 1. Ensure Dokku app exists
echo "Checking if Dokku app '$APP_NAME' exists..."
if ! sudo dokku apps:exists "$APP_NAME" >/dev/null 2>&1; then
    echo "Creating Dokku app '$APP_NAME'..."
    sudo dokku apps:create "$APP_NAME"
else
    echo "App '$APP_NAME' already exists."
fi

# 2. Ensure Git remote is configured
if ! git remote | grep -q "^$REMOTE_NAME$"; then
    echo "Adding git remote '$REMOTE_NAME'..."
    git remote add "$REMOTE_NAME" "$REMOTE_URL"
else
    # Update remote URL just in case
    git remote set-url "$REMOTE_NAME" "$REMOTE_URL"
fi

# 3. Push to Dokku
echo "Pushing code to Dokku..."
git push "$REMOTE_NAME" main

# 4. Configure Port Mapping
echo "Configuring port mapping: $EXTERNAL_PORT -> $INTERNAL_PORT..."
sudo dokku ports:set "$APP_NAME" "http:$EXTERNAL_PORT:$INTERNAL_PORT"

# 5. Get Server IP
IP=$(hostname -I | awk '{print $1}')

echo "-----------------------------------------------"
echo "Deployment Complete!"
echo "Access your app at: http://$IP:$EXTERNAL_PORT"
echo "-----------------------------------------------"
