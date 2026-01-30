#!/bin/bash
set -e

echo "🚀 Starting backend deployment..."

# Variables
DOCKER_USERNAME="${DOCKER_USERNAME}"
IMAGE_NAME="starttech-backend"
IMAGE_TAG="${IMAGE_TAG:-latest}"
ASG_NAME="${ASG_NAME}"

# Build Docker image
echo "📦 Building Docker image..."
cd backend
docker build -t ${DOCKER_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG} .

# Push to Docker Hub
echo "🔼 Pushing to Docker Hub..."
docker push ${DOCKER_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG}

# Get instances from ASG
echo "🔍 Getting instances from Auto Scaling Group..."
INSTANCE_IDS=$(aws autoscaling describe-auto-scaling-groups \
  --auto-scaling-group-names ${ASG_NAME} \
  --query 'AutoScalingGroups[0].Instances[?HealthStatus==`Healthy`].InstanceId' \
  --output text)

# Deploy to each instance
for INSTANCE_ID in ${INSTANCE_IDS}; do
  echo "📡 Deploying to instance: ${INSTANCE_ID}"
  
  aws ssm send-command \
    --instance-ids ${INSTANCE_ID} \
    --document-name "AWS-RunShellScript" \
    --parameters "commands=[
      'docker pull ${DOCKER_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG}',
      'docker stop ${IMAGE_NAME} || true',
      'docker rm ${IMAGE_NAME} || true',
      'docker run -d --name ${IMAGE_NAME} -p 8080:8080 --env-file /app/.env ${DOCKER_USERNAME}/${IMAGE_NAME}:${IMAGE_TAG}'
    ]" \
    --output text
done

echo "✅ Backend deployment complete!"