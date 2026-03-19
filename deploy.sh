#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
IMG_DIR="$SCRIPT_DIR/UserProfileApp/img"
RG_NAME="rg-webapp-demo"
APP_NAME="demo-webapp-12345"

STORAGE_NAME=$(az storage account list --resource-group $RG_NAME --query "[0].name" -o tsv)
SQL_SERVER=$(az sql server list --resource-group $RG_NAME --query "[0].name" -o tsv)

echo "=========================================="
echo "🚀 DEPLOY APPLICATION TO AZURE"
echo "=========================================="

echo "App Service: $APP_NAME"
echo "Storage: $STORAGE_NAME"
echo "SQL Server: $SQL_SERVER"
echo ""

echo "1️⃣ Enable App Service public access temporarily..."

az webapp update \
  --resource-group $RG_NAME \
  --name $APP_NAME \
  --set publicNetworkAccess=Enabled \
  --output none

echo "2️⃣ Update App Settings..."

az webapp config appsettings set \
  --resource-group $RG_NAME \
  --name $APP_NAME \
  --settings AzureStorage__AccountName=$STORAGE_NAME \
  --output none

echo "3️⃣ Build application..."

cd "$SCRIPT_DIR/UserProfileApp"
dotnet restore
dotnet publish -c Release -o ./publish

echo "4️⃣ Create deployment package..."

cd publish
zip -r ../deploy.zip .
cd ..

echo "5️⃣ Deploy application..."

az webapp deploy \
  --resource-group $RG_NAME \
  --name $APP_NAME \
  --src-path deploy.zip \
  --type zip

echo "6️⃣ Restarting App Service..."

az webapp restart \
  --resource-group $RG_NAME \
  --name $APP_NAME

echo "7️⃣ Disable public access..."

az webapp update \
  --resource-group $RG_NAME \
  --name $APP_NAME \
  --set publicNetworkAccess=Disabled \
  --output none

echo "8️⃣ Create blob container..."

az storage container create \
  --name user-pictures \
  --account-name $STORAGE_NAME \
  --auth-mode login \
  --output none 2>/dev/null || echo "Container exists"

echo "9️⃣ Upload images to blob storage..."

az storage blob upload-batch \
  --account-name $STORAGE_NAME \
  --destination user-pictures \
  --source "$IMG_DIR" \
  --auth-mode login

echo "=========================================="
echo "✅ DEPLOYMENT COMPLETE"
echo "=========================================="

APP_GW_IP=$(az network public-ip show \
  --resource-group $RG_NAME \
  --name app-gateway-pip \
  --query ipAddress -o tsv)

echo "Access application:"
echo "http://$APP_GW_IP"