# Selenium Testing Guide

This document provides instructions for running automated Selenium tests for the Simple Web Application.

## Prerequisites

1. **Node.js and npm** - Install from https://nodejs.org
2. **Google Chrome** - Install the latest version from https://google.com/chrome
3. **ChromeDriver** - Will be installed automatically via npm

## Installation

```bash
# Install all dependencies
npm install

# Verify chromedriver is installed
npx chromedriver --version
```

## Running Tests

### Step 1: Start the Application

```bash
npm start
```

The application will be running on `http://localhost:3000`

### Step 2: Run Selenium Tests

In a new terminal:

```bash
npm run test:selenium
```

Or directly with node:

```bash
node tests/selenium-test.js
```

## Test Cases

The test suite includes the following test cases:

1. **Page Title Verification** - Verifies the page title is correct
2. **Greeting Button Click** - Tests the greeting API endpoint
3. **Counter Increment** - Tests incrementing the counter
4. **Counter Reset** - Tests resetting the counter to 0
5. **Status Message Display** - Verifies status message appears
6. **Feedback Form Exists** - Ensures feedback form elements are present
7. **Custom Greeting with Name** - Tests dynamic greeting with custom name

## Expected Output

```
========================================
Starting Selenium Tests for Simple Web App
========================================

[INFO] Chrome WebDriver initialized successfully

[INFO] Navigating to http://localhost:3000...

✓ Page Title Verification: PASSED
✓ Greeting Button Click: PASSED
✓ Counter Increment: PASSED
✓ Counter Reset: PASSED
✓ Status Message Display: PASSED
✓ Feedback Form Exists: PASSED
✓ Custom Greeting with Name: PASSED

========================================
Test Summary
========================================
Total Tests: 7
Passed: 7
Failed: 0
Success Rate: 100.00%
========================================
```

## Troubleshooting

### ChromeDriver version mismatch
If you encounter version mismatch errors, update chromedriver:
```bash
npm update chromedriver
```

### Chrome not found
Ensure Google Chrome is installed and in your PATH. You can also specify the chrome path in the test script if needed.

### Connection refused
Ensure the web application is running on port 3000 before running tests.

## Running Tests in Headless Mode

To run tests in headless mode (without displaying the browser):

Edit `tests/selenium-test.js` and uncomment this line:
```javascript
options.addArguments('--headless', '--disable-gpu');
```

## CI/CD Integration

To integrate these tests in a CI/CD pipeline:

```bash
# Install dependencies
npm install

# Start the application in the background
npm start &

# Wait for application to start
sleep 5

# Run tests
npm run test:selenium
```

The exit code will be:
- `0` - All tests passed
- `1` - One or more tests failed
