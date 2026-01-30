#!/bin/bash
set -e

echo "⏮️  Starting rollback..."

# Get previous successful deployment
PREVIOUS_TAG=$(git describe --tags --abbrev=0 HEAD^)

if [ -z "$PREVIOUS_TAG" ]; then
  echo "❌ No previous tag found"
  exit 1
fi

echo "Rolling back to: $PREVIOUS_TAG"

# Rollback backend
echo "Rolling back backend..."
./scripts/deploy-backend.sh

# Rollback frontend
echo "Rolling back frontend..."
git checkout $PREVIOUS_TAG frontend/
./scripts/deploy-frontend.sh

echo "✅ Rollback complete!"