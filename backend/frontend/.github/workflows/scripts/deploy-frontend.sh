#!/bin/bash
set -e

echo "🚀 Starting frontend deployment..."

# Variables
BUCKET_NAME="${FRONTEND_BUCKET_NAME}"
CLOUDFRONT_ID="${CLOUDFRONT_DISTRIBUTION_ID}"
API_URL="${ALB_DNS_NAME}"

# Build frontend
echo "📦 Building frontend..."
cd frontend
REACT_APP_API_URL=https://${API_URL} npm run build

# Deploy to S3
echo "☁️  Uploading to S3..."
aws s3 sync build/ s3://${BUCKET_NAME} \
  --delete \
  --cache-control "public, max-age=31536000, immutable" \
  --exclude "*.html" \
  --exclude "service-worker.js"

# HTML files with no cache
aws s3 sync build/ s3://${BUCKET_NAME} \
  --exclude "*" \
  --include "*.html" \
  --include "service-worker.js" \
  --cache-control "no-cache, no-store, must-revalidate"

# Invalidate CloudFront
echo "🔄 Invalidating CloudFront cache..."
aws cloudfront create-invalidation \
  --distribution-id ${CLOUDFRONT_ID} \
  --paths "/*"

echo "✅ Frontend deployment complete!"