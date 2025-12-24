#!/bin/bash

# SeaweedFS Dokploy Deployment Script
# This script helps prepare the SeaweedFS project for deployment to Dokploy

set -e

echo "🚀 Preparing SeaweedFS for Dokploy deployment..."

# Create .env file from example if it doesn't exist
if [ ! -f .env ]; then
    echo "📝 Creating .env file from example..."
    cp .env.example .env
    echo "✅ .env file created. Please edit it with your configuration!"
fi

# Validate required files exist
echo "🔍 Validating required files..."

REQUIRED_FILES=(
    "docker-compose.yml"
    "docker/filer.toml"
    "docker/compose/s3.json"
)

for file in "${REQUIRED_FILES[@]}"; do
    if [ ! -f "$file" ]; then
        echo "❌ Required file missing: $file"
        exit 1
    else
        echo "✅ Found: $file"
    fi
done

# Check Docker Compose syntax
echo "🔧 Validating Docker Compose configuration..."
if command -v docker-compose &> /dev/null; then
    docker-compose config > /dev/null
    echo "✅ Docker Compose configuration is valid"
else
    echo "⚠️  docker-compose not found. Skipping validation."
fi

echo ""
echo "🎉 SeaweedFS is ready for Dokploy deployment!"
echo ""
echo "Next steps:"
echo "1. Review and edit the .env file with your configuration"
echo "2. In Dokploy dashboard, create a new application"
echo "3. Choose 'Docker Compose' deployment method"
echo "4. Upload the docker-compose.yml file or repository"
echo "5. Configure environment variables in Dokploy"
echo "6. Deploy the application"
echo ""
echo "📖 See DOKPLOY_DEPLOYMENT.md for detailed instructions"
