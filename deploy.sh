#!/bin/bash

# Simple Web App - Docker Deployment Script
# This script automates the build, deployment, and testing of the web application in Docker

set -e

echo "=========================================="
echo "Simple Web App - Docker Deployment Script"
echo "=========================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
IMAGE_NAME="simple-web-app"
IMAGE_TAG="1.0"
CONTAINER_NAME="simple-web-app"
PORT="3000"

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Step 1: Check Docker Installation
print_status "Checking Docker installation..."
if ! command -v docker &> /dev/null; then
    print_error "Docker is not installed. Please install Docker first."
    exit 1
fi
print_success "Docker is installed: $(docker --version)"
echo ""

# Step 2: Clean up existing container
print_status "Cleaning up existing containers..."
if docker ps -a --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$"; then
    print_warning "Stopping existing container..."
    docker stop ${CONTAINER_NAME} || true
    docker rm ${CONTAINER_NAME} || true
    print_success "Existing container removed"
fi
echo ""

# Step 3: Build Docker Image
print_status "Building Docker image: ${IMAGE_NAME}:${IMAGE_TAG}..."
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .
print_success "Docker image built successfully"
echo ""

# Step 4: Verify Image
print_status "Verifying Docker image..."
docker images | grep ${IMAGE_NAME}
print_success "Docker image verified"
echo ""

# Step 5: Run Docker Container
print_status "Running Docker container..."
docker run -d \
    --name ${CONTAINER_NAME} \
    -p ${PORT}:3000 \
    ${IMAGE_NAME}:${IMAGE_TAG}
print_success "Docker container started"
echo ""

# Step 6: Wait for container to be healthy
print_status "Waiting for application to start..."
sleep 5
for i in {1..30}; do
    if docker exec ${CONTAINER_NAME} curl -f http://localhost:3000 > /dev/null 2>&1; then
        print_success "Application is healthy"
        break
    fi
    if [ $i -eq 30 ]; then
        print_error "Application failed to start"
        docker logs ${CONTAINER_NAME}
        exit 1
    fi
    echo -n "."
    sleep 1
done
echo ""
echo ""

# Step 7: Display container information
print_status "Container Information:"
echo "=========================================="
docker inspect ${CONTAINER_NAME} --format='
Container ID: {{.Id}}
Status: {{.State.Status}}
Health: {{.State.Health.Status}}
Port Mapping: {{.NetworkSettings.Ports}}
'
echo "=========================================="
echo ""

# Step 8: Show logs
print_status "Application Logs:"
echo "=========================================="
docker logs ${CONTAINER_NAME}
echo "=========================================="
echo ""

# Step 9: Test the application
print_status "Testing application endpoints..."
echo ""

# Test 1: Home page
print_status "Testing home page..."
if docker exec ${CONTAINER_NAME} curl -f http://localhost:3000 > /dev/null 2>&1; then
    print_success "Home page is accessible"
else
    print_error "Home page is not accessible"
fi

# Test 2: Greeting API
print_status "Testing greeting API..."
GREETING=$(docker exec ${CONTAINER_NAME} curl -s "http://localhost:3000/api/greeting?name=DockerTest")
echo "Response: $GREETING"
if echo "$GREETING" | grep -q "Hello"; then
    print_success "Greeting API is working"
else
    print_error "Greeting API failed"
fi

echo ""
echo "=========================================="
echo "Deployment Complete!"
echo "=========================================="
echo ""
echo -e "${GREEN}✓ Application is running at: http://localhost:${PORT}${NC}"
echo -e "${GREEN}✓ Container name: ${CONTAINER_NAME}${NC}"
echo -e "${GREEN}✓ Image: ${IMAGE_NAME}:${IMAGE_TAG}${NC}"
echo ""
echo "Useful commands:"
echo "  View logs:        docker logs ${CONTAINER_NAME}"
echo "  Follow logs:      docker logs -f ${CONTAINER_NAME}"
echo "  Stop container:   docker stop ${CONTAINER_NAME}"
echo "  Start container:  docker start ${CONTAINER_NAME}"
echo "  Remove container: docker rm ${CONTAINER_NAME}"
echo ""
