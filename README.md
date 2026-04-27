# Simple Web Application

A demonstration web application built with Node.js and Express for DevOps training and practice.

## Features

- Greeting API endpoint
- Interactive counter application
- RESTful API endpoints
- Docker support
- Selenium test automation ready

## Getting Started

### Installation

```bash
npm install
```

### Running the Application

```bash
npm start
```

The application will be available at `http://localhost:3000`

## API Endpoints

- `GET /` - Serves the main HTML page
- `GET /api/greeting?name=YourName` - Returns a greeting message
- `POST /api/counter` - Increments counter value

## Docker

### Build the Docker Image

```bash
docker build -t simple-web-app .
```

### Run the Docker Container

```bash
docker run -p 3000:3000 simple-web-app
```

## Testing

Run Selenium tests:

```bash
node tests/selenium-test.js
```

## Project Structure

```
.
├── server.js           # Express server
├── public/
│   └── index.html      # Main web page
├── tests/
│   └── selenium-test.js # Selenium tests
├── Dockerfile          # Docker configuration
├── package.json        # Dependencies
└── README.md          # Documentation
```
