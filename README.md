# starttech-application


# StartTech Application

Full-stack application with automated CI/CD pipeline on AWS.

## Architecture

- **Frontend**: React → S3 → CloudFront
- **Backend**: Golang → EC2 (Auto Scaling) → ALB
- **Cache**: Redis (ElastiCache)
- **Database**: MongoDB Atlas
- **Infrastructure**: Terraform
- **CI/CD**: GitHub Actions

## Prerequisites

- AWS Account
- MongoDB Atlas Account
- Docker Hub Account
- GitHub Account

## Local Development

### Backend
```bash
cd backend
go mod download
export MONGODB_URI="your-mongodb-uri"
export REDIS_HOST="localhost"
export REDIS_PORT="6379"
go run main.go
```

### Frontend
```bash
cd frontend
npm install
REACT_APP_API_URL=http://localhost:8080 npm start
```

## Deployment

### Automatic Deployment

Push to `main` branch triggers automatic deployment:
```bash
git add .
git commit -m "Your changes"
git push origin main
```

### Manual Deployment

Backend:
```bash
export DOCKER_USERNAME="your-username"
export IMAGE_TAG="v1.0.0"
export ASG_NAME="starttech-dev-asg"
./scripts/deploy-backend.sh
```

Frontend:
```bash
export FRONTEND_BUCKET_NAME="your-bucket-name"
export CLOUDFRONT_DISTRIBUTION_ID="your-distribution-id"
export ALB_DNS_NAME="your-alb-dns"
./scripts/deploy-frontend.sh
```

## Health Checks
```bash
export ALB_DNS_NAME="your-alb-dns"
export CLOUDFRONT_DOMAIN="your-cloudfront-domain"
./scripts/health-check.sh
```

## Rollback
```bash
./scripts/rollback.sh
```

## Monitoring

- **CloudWatch Logs**: `/aws/ec2/starttech-dev-backend`
- **CloudWatch Metrics**: EC2 Auto Scaling Group metrics
- **Application Logs**: Check EC2 instances via SSH or SSM

## Environment Variables

### Backend
- `MONGODB_URI`: MongoDB connection string
- `REDIS_HOST`: Redis host
- `REDIS_PORT`: Redis port (default: 6379)
- `PORT`: Application port (default: 8080)

### Frontend
- `REACT_APP_API_URL`: Backend API URL

## API Endpoints

- `GET /health` - Health check
- `GET /api/items` - List all items
- `POST /api/items` - Create new item

## License

MIT
