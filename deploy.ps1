# Simple Web App - Docker Deployment Script (PowerShell)
# This script automates the build, deployment, and testing of the web application in Docker

param(
    [string]$ImageName = "simple-web-app",
    [string]$ImageTag = "1.0",
    [string]$ContainerName = "simple-web-app",
    [int]$Port = 3000
)

$ErrorActionPreference = "Stop"

# Function to print colored output
function Print-Status {
    param([string]$Message)
    Write-Host "[INFO]" -ForegroundColor Cyan -NoNewline
    Write-Host " $Message"
}

function Print-Success {
    param([string]$Message)
    Write-Host "[SUCCESS]" -ForegroundColor Green -NoNewline
    Write-Host " $Message"
}

function Print-Warning {
    param([string]$Message)
    Write-Host "[WARNING]" -ForegroundColor Yellow -NoNewline
    Write-Host " $Message"
}

function Print-Error {
    param([string]$Message)
    Write-Host "[ERROR]" -ForegroundColor Red -NoNewline
    Write-Host " $Message"
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Blue
Write-Host "Simple Web App - Docker Deployment Script" -ForegroundColor Blue
Write-Host "==========================================" -ForegroundColor Blue
Write-Host ""

# Step 1: Check Docker Installation
Print-Status "Checking Docker installation..."
try {
    $dockerVersion = docker --version
    Print-Success "Docker is installed: $dockerVersion"
    Write-Host ""
}
catch {
    Print-Error "Docker is not installed. Please install Docker first."
    exit 1
}

# Step 2: Clean up existing container
Print-Status "Cleaning up existing containers..."
$existingContainer = docker ps -a --filter "name=$ContainerName" --format "table {{.Names}}" 2>$null | Select-Object -Skip 1
if ($existingContainer) {
    Print-Warning "Stopping and removing existing container..."
    docker stop $ContainerName 2>$null | Out-Null
    docker rm $ContainerName 2>$null | Out-Null
    Print-Success "Existing container removed"
}
Write-Host ""

# Step 3: Build Docker Image
Print-Status "Building Docker image: ${ImageName}:${ImageTag}..."
docker build -t "${ImageName}:${ImageTag}" .
Print-Success "Docker image built successfully"
Write-Host ""

# Step 4: Verify Image
Print-Status "Verifying Docker image..."
docker images | Select-Object Repository, Tag, ImageID, Size | Where-Object {$_.Repository -eq $ImageName}
Print-Success "Docker image verified"
Write-Host ""

# Step 5: Run Docker Container
Print-Status "Running Docker container..."
docker run -d `
    --name $ContainerName `
    -p "${Port}:3000" `
    "${ImageName}:${ImageTag}"

Print-Success "Docker container started"
Write-Host ""

# Step 6: Wait for container to be healthy
Print-Status "Waiting for application to start..."
Start-Sleep -Seconds 5
$maxAttempts = 30
$attempt = 0

while ($attempt -lt $maxAttempts) {
    try {
        $response = docker exec $ContainerName curl -f http://localhost:3000 2>$null
        if ($response) {
            Print-Success "Application is healthy"
            break
        }
    }
    catch {
        # Application not ready yet
    }
    
    if ($attempt -eq $maxAttempts - 1) {
        Print-Error "Application failed to start"
        docker logs $ContainerName
        exit 1
    }
    
    Write-Host "." -NoNewline
    Start-Sleep -Seconds 1
    $attempt++
}
Write-Host ""
Write-Host ""

# Step 7: Display container information
Print-Status "Container Information:"
Write-Host "==========================================" -ForegroundColor Green
$containerInfo = docker inspect $ContainerName --format='{{json .}}' | ConvertFrom-Json
Write-Host "Container ID: $($containerInfo.Id.Substring(0, 12))"
Write-Host "Status: $($containerInfo.State.Status)"
Write-Host "Health: $($containerInfo.State.Health.Status)"
Write-Host "Port: $Port -> 3000"
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""

# Step 8: Show logs
Print-Status "Application Logs:"
Write-Host "==========================================" -ForegroundColor Green
docker logs $ContainerName
Write-Host "==========================================" -ForegroundColor Green
Write-Host ""

# Step 9: Test the application
Print-Status "Testing application endpoints..."
Write-Host ""

# Test 1: Home page
Print-Status "Testing home page..."
try {
    $response = docker exec $ContainerName curl -f http://localhost:3000 2>$null
    if ($response) {
        Print-Success "Home page is accessible"
    }
}
catch {
    Print-Error "Home page is not accessible"
}

# Test 2: Greeting API
Print-Status "Testing greeting API..."
try {
    $response = docker exec $ContainerName curl -s "http://localhost:3000/api/greeting?name=DockerTest" 2>$null
    Write-Host "Response: $response"
    if ($response -match "Hello") {
        Print-Success "Greeting API is working"
    }
}
catch {
    Print-Error "Greeting API failed"
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Blue
Write-Host "Deployment Complete!" -ForegroundColor Blue
Write-Host "==========================================" -ForegroundColor Blue
Write-Host ""
Write-Host "✓ Application is running at: http://localhost:$Port" -ForegroundColor Green
Write-Host "✓ Container name: $ContainerName" -ForegroundColor Green
Write-Host "✓ Image: ${ImageName}:${ImageTag}" -ForegroundColor Green
Write-Host ""
Write-Host "Useful commands:"
Write-Host "  View logs:        docker logs $ContainerName"
Write-Host "  Follow logs:      docker logs -f $ContainerName"
Write-Host "  Stop container:   docker stop $ContainerName"
Write-Host "  Start container:  docker start $ContainerName"
Write-Host "  Remove container: docker rm $ContainerName"
Write-Host ""
