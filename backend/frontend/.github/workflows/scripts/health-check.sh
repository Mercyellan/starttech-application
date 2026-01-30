#!/bin/bash
set -e

echo "🏥 Running health checks..."

# Variables
ALB_DNS="${ALB_DNS_NAME}"
CLOUDFRONT_DOMAIN="${CLOUDFRONT_DOMAIN}"

# Check backend health
echo "Checking backend..."
BACKEND_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://${ALB_DNS}/health)

if [ "$BACKEND_STATUS" -eq 200 ]; then
  echo "✅ Backend is healthy"
else
  echo "❌ Backend health check failed (Status: $BACKEND_STATUS)"
  exit 1
fi

# Check frontend
echo "Checking frontend..."
FRONTEND_STATUS=$(curl -s -o /dev/null -w "%{http_code}" https://${CLOUDFRONT_DOMAIN})

if [ "$FRONTEND_STATUS" -eq 200 ]; then
  echo "✅ Frontend is healthy"
else
  echo "❌ Frontend health check failed (Status: $FRONTEND_STATUS)"
  exit 1
fi

echo "✅ All health checks passed!"