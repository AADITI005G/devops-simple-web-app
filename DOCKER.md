# Docker Deployment Guide

This guide provides instructions for building and running the Simple Web Application in a Docker container.

## Prerequisites

1. **Docker** - Install from https://docker.com
2. **Docker Compose** (optional) - Usually installed with Docker Desktop

## Building the Docker Image

### Method 1: Using Docker CLI

```bash
# Build the Docker image
docker build -t simple-web-app:1.0 .

# Verify the image was created
docker images | grep simple-web-app
```

### Method 2: Using Docker Compose

```bash
# Build using docker-compose
docker-compose build
```

## Running the Container

### Method 1: Using Docker CLI

```bash
# Run the container
docker run -d -p 3000:3000 --name simple-web-app simple-web-app:1.0

# Verify the container is running
docker ps

# View logs
docker logs simple-web-app

# Follow logs in real-time
docker logs -f simple-web-app
```

### Method 2: Using Docker Compose

```bash
# Start the container
docker-compose up -d

# Verify the container is running
docker-compose ps

# View logs
docker-compose logs

# Follow logs in real-time
docker-compose logs -f
```

## Accessing the Application

Once the container is running, access the application at:
```
http://localhost:3000
```

## Container Management

### Stop the Container

```bash
# Using Docker CLI
docker stop simple-web-app

# Using Docker Compose
docker-compose stop
```

### Remove the Container

```bash
# Using Docker CLI
docker rm simple-web-app

# Using Docker Compose
docker-compose down
```

### View Container Details

```bash
# Inspect container
docker inspect simple-web-app

# View logs
docker logs simple-web-app

# Execute commands in container
docker exec -it simple-web-app bash
docker exec -it simple-web-app sh
```

## Building Images with Different Tags

```bash
# Build with version tag
docker build -t simple-web-app:latest .
docker build -t simple-web-app:v1.0.0 .

# Build with registry prefix (for pushing to Docker Hub)
docker build -t username/simple-web-app:latest .
```

## Environment Variables

You can pass environment variables to the container:

```bash
docker run -d \
  -p 3000:3000 \
  -e NODE_ENV=production \
  --name simple-web-app \
  simple-web-app:1.0
```

Or using docker-compose:

```yaml
environment:
  - NODE_ENV=production
  - LOG_LEVEL=info
```

## Port Mapping

To run the container on a different port:

```bash
# Run on port 8080 instead of 3000
docker run -d -p 8080:3000 --name simple-web-app simple-web-app:1.0

# Now access at http://localhost:8080
```

## Health Checks

The container includes a health check that verifies the application is responding correctly:

```bash
# Check container health
docker inspect --format='{{.State.Health.Status}}' simple-web-app

# Possible values: starting, healthy, unhealthy, none
```

## Volume Mounting

To make static files editable without rebuilding:

```bash
docker run -d \
  -p 3000:3000 \
  -v $(pwd)/public:/app/public \
  --name simple-web-app \
  simple-web-app:1.0
```

## Pushing to Docker Hub

```bash
# Tag the image
docker tag simple-web-app:1.0 username/simple-web-app:1.0

# Login to Docker Hub
docker login

# Push the image
docker push username/simple-web-app:1.0

# Pull the image
docker pull username/simple-web-app:1.0
```

## Troubleshooting

### Application won't start
```bash
# Check logs
docker logs simple-web-app

# Check if port is already in use
docker port simple-web-app
```

### Connection refused
```bash
# Verify container is running
docker ps

# Check if application is listening
docker exec simple-web-app netstat -tlnp | grep 3000
```

### Out of memory
```bash
# Set memory limit
docker run -d -p 3000:3000 -m 512m --name simple-web-app simple-web-app:1.0
```

## Best Practices

1. **Use Alpine images** - Smaller image size and faster deployment
2. **Minimize layers** - Combine RUN commands when possible
3. **Use .dockerignore** - Exclude unnecessary files from build context
4. **Set health checks** - Enable container orchestration systems to detect failures
5. **Use environment variables** - Make configuration flexible
6. **Implement logging** - Ensure logs are sent to stdout/stderr
7. **Use specific versions** - Avoid using `latest` tag in production

## Dockerfile Explanation

```dockerfile
# Use official Node.js runtime (Alpine Linux variant is smaller)
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install production dependencies only
RUN npm install --production

# Copy application code
COPY . .

# Expose port
EXPOSE 3000

# Set environment
ENV NODE_ENV=production

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:3000', ...)"

# Run application
CMD ["npm", "start"]
```

## Performance Tips

1. **Multi-stage builds** - Reduce final image size
2. **Layer caching** - Put less frequently changing commands earlier
3. **Alpine Linux** - Minimal base image
4. **Resource limits** - Set CPU and memory limits
5. **Logging** - Configure log rotation and aggregation

## Security Best Practices

1. **Use specific versions** - Avoid unpinned dependencies
2. **Scan images** - Use `docker scan` for vulnerabilities
3. **Run as non-root** - Create and use a non-root user
4. **Don't store secrets** - Use environment variables or secrets management
5. **Keep images updated** - Regularly rebuild with latest base images
