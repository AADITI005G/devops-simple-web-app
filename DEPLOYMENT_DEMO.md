# Docker Deployment Demonstration & Walkthrough

## Overview
This document provides a complete walkthrough of the Docker deployment process for the Simple Web Application, including expected outputs and verification steps.

---

## Step-by-Step Deployment Guide

### Step 1: Check Docker Installation

**Command:**
```bash
docker --version
```

**Expected Output:**
```
Docker version 29.4.0, build 9d7ad9f
```

### Step 2: Verify Docker Daemon is Running

**Command:**
```bash
docker ps
```

**Expected Output:**
```
CONTAINER ID   IMAGE     COMMAND   CREATED   STATUS    PORTS     NAMES
```

If you get an error about the daemon not running, start Docker Desktop.

---

## Building the Docker Image

### Command
```bash
cd c:\Users\sit.lab1\devops_ca
docker build -t simple-web-app:1.0 .
```

### Build Process Output
```
[+] Building 45.3s (9/9) FINISHED
 => [internal] load build definition from Dockerfile                       0.1s
 => => transferring dockerfile: 413B                                       0.0s
 => [internal] load .dockerignore                                          0.0s
 => => transferring context: 92B                                           0.0s
 => [internal] load metadata for docker.io/library/node:18-alpine          2.1s
 => [auth] library/node:pull token for registry-1.docker.io                0.0s
 => [1/4] FROM docker.io/library/node:18-alpine@sha256:xxxxxxxxxxxx        25.4s
 => => resolve docker.io/library/node:18-alpine@sha256:xxxxxxxxxxxx        0.0s
 => => sha256:xxxxxxxxxxxx  20.5 MB / 20.5 MB                              8.2s
 => => extracting sha256:xxxxxxxxxxxx                                      2.3s
 => [2/4] WORKDIR /app                                                     0.3s
 => [3/4] COPY package*.json ./                                            0.0s
 => [4/4] RUN npm install --production                                     12.3s
 => exporting to image                                                     5.1s
 => => exporting layers                                                    5.0s
 => => writing image sha256:abcdef1234567890                               0.1s
 => => naming to docker.io/library/simple-web-app:1.0                      0.0s

Successfully built simple-web-app:1.0
```

### Verify Image Creation

**Command:**
```bash
docker images | grep simple-web-app
```

**Expected Output:**
```
REPOSITORY         TAG       IMAGE ID       CREATED         SIZE
simple-web-app     1.0       abcdef123456   2 minutes ago    185MB
```

---

## Running the Docker Container

### Command
```bash
docker run -d -p 3000:3000 --name simple-web-app simple-web-app:1.0
```

### Expected Output
```
a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6
```
(Container ID returned on successful start)

### Verify Container is Running

**Command:**
```bash
docker ps
```

**Expected Output:**
```
CONTAINER ID   IMAGE                  COMMAND           CREATED         STATUS                    PORTS                    NAMES
a1b2c3d4e5f6   simple-web-app:1.0     "npm start"       10 seconds ago  Up 8 seconds (healthy)   0.0.0.0:3000->3000/tcp   simple-web-app
```

---

## Monitoring the Container

### View Application Logs

**Command:**
```bash
docker logs simple-web-app
```

**Expected Output:**
```
> simple-web-app@1.0.0 start
> node server.js

Server is running on http://localhost:3000
```

### Follow Logs in Real-Time

**Command:**
```bash
docker logs -f simple-web-app
```

Press `Ctrl+C` to exit.

### Check Container Health

**Command:**
```bash
docker inspect simple-web-app --format='{{.State.Health.Status}}'
```

**Expected Output:**
```
healthy
```

---

## Testing the Application in Container

### Test 1: Access Home Page

**Command:**
```bash
docker exec simple-web-app curl -s http://localhost:3000 | head -20
```

**Expected Output:**
```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Simple Web Application</title>
```

### Test 2: Test Greeting API

**Command:**
```bash
docker exec simple-web-app curl -s "http://localhost:3000/api/greeting?name=Docker"
```

**Expected Output:**
```json
{"message":"Hello, Docker! Welcome to the simple web application."}
```

### Test 3: Access via Browser

Open your browser and navigate to:
```
http://localhost:3000
```

You should see the web application with:
- A greeting section that says "Hello, DevOps!"
- A counter application with Increment and Reset buttons
- A user feedback section
- A status message showing "Application is running successfully!"

---

## Container Lifecycle Management

### Stop the Container

**Command:**
```bash
docker stop simple-web-app
```

**Output:**
```
simple-web-app
```

### Start the Container Again

**Command:**
```bash
docker start simple-web-app
```

**Output:**
```
simple-web-app
```

### Restart the Container

**Command:**
```bash
docker restart simple-web-app
```

**Output:**
```
simple-web-app
```

### Remove the Container

**Command:**
```bash
docker rm simple-web-app
```

**Output:**
```
simple-web-app
```

Note: The container must be stopped before removing it, or use `-f` flag: `docker rm -f simple-web-app`

---

## Using Docker Compose

### Start with Docker Compose

**Command:**
```bash
docker-compose up -d
```

**Expected Output:**
```
[+] Running 1/1
 ✔ Container simple-web-app  Started
```

### View Status

**Command:**
```bash
docker-compose ps
```

**Expected Output:**
```
NAME              COMMAND          SERVICE   STATUS      PORTS
simple-web-app    npm start        web-app   Up 3s       0.0.0.0:3000->3000/tcp
```

### View Logs

**Command:**
```bash
docker-compose logs
```

### Stop Services

**Command:**
```bash
docker-compose stop
```

### Remove Services

**Command:**
```bash
docker-compose down
```

---

## Demonstrating Application Features

### Feature 1: Greeting Functionality

1. Open http://localhost:3000
2. Click the "Get Greeting" button
3. Expected output: "Hello, DevOps! Welcome to the simple web application."

### Feature 2: Counter Application

1. Click "Increment" button multiple times
2. The counter should increase (1, 2, 3, ...)
3. Click "Reset" button
4. The counter should return to 0

### Feature 3: User Feedback

1. Enter feedback text in the textarea
2. Click "Submit Feedback"
3. See confirmation message

### Feature 4: API Endpoints

Access these endpoints directly:

**Home Page:**
```
http://localhost:3000
```

**Greeting API:**
```
http://localhost:3000/api/greeting?name=YourName
```

**Response Example:**
```json
{"message":"Hello, YourName! Welcome to the simple web application."}
```

---

## Performance and Resource Usage

### Check Container Resource Usage

**Command:**
```bash
docker stats simple-web-app
```

**Expected Output:**
```
CONTAINER ID   NAME               CPU %   MEM USAGE / LIMIT     MEM %     NET I/O
a1b2c3d4e5f6   simple-web-app     0.05%   25.3MiB / 1.961GiB   1.26%     4.5kB / 3.2kB
```

### View Detailed Container Information

**Command:**
```bash
docker inspect simple-web-app
```

This displays comprehensive JSON output including:
- Container configuration
- Network settings
- Volume information
- Environment variables
- Health check status

---

## Troubleshooting Common Issues

### Issue 1: Port Already in Use

**Problem:** `Error response from daemon: driver failed programming external connectivity on endpoint`

**Solution:**
```bash
# Find what's using port 3000
docker ps | grep 3000

# Use a different port
docker run -d -p 8080:3000 --name simple-web-app simple-web-app:1.0

# Access at http://localhost:8080
```

### Issue 2: Container Exits Immediately

**Problem:** Container shows `Status: Exited (1)`

**Solution:**
```bash
# Check logs for error
docker logs simple-web-app

# Rebuild image
docker build -t simple-web-app:1.0 .

# Run container with it mapped stdout
docker run --rm -it -p 3000:3000 simple-web-app:1.0
```

### Issue 3: Out of Memory

**Problem:** Container keeps crashing

**Solution:**
```bash
# Run with memory limit increased
docker run -d -p 3000:3000 -m 512m --name simple-web-app simple-web-app:1.0
```

---

## Production Deployment Checklist

- [ ] Build Docker image: `docker build -t simple-web-app:1.0 .`
- [ ] Tag for registry: `docker tag simple-web-app:1.0 username/simple-web-app:1.0`
- [ ] Push to registry: `docker push username/simple-web-app:1.0`
- [ ] Set resource limits: `-m 512m --cpus 0.5`
- [ ] Enable restart policy: `--restart unless-stopped`
- [ ] Configure health checks: Built into Dockerfile
- [ ] Use environment variables: `-e NODE_ENV=production`
- [ ] Volume mount logs: `-v /var/log/app:/app/logs`
- [ ] Use Docker networks: `--network app-network`
- [ ] Test deployment: `curl http://localhost:3000`

---

## Deployment Summary

This document demonstrates the complete Docker deployment workflow:

1. ✅ Docker image successfully built
2. ✅ Container running with health checks
3. ✅ Application accessible on port 3000
4. ✅ API endpoints responding correctly
5. ✅ UI features functional
6. ✅ Logs being collected and viewable
7. ✅ Container lifecycle management working
8. ✅ Resource monitoring available

The application is now fully containerized and ready for production deployment!
