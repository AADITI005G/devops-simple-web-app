const { Builder, By, until } = require('selenium-webdriver');
const chrome = require('selenium-webdriver/chrome');

// Test configuration
const TEST_URL = 'http://localhost:3000';
const TIMEOUT = 10000; // 10 seconds

// Test results
let testResults = {
  passed: 0,
  failed: 0,
  tests: []
};

// Helper function to log test results
function logTest(testName, status, message = '') {
  const result = { testName, status, message };
  testResults.tests.push(result);
  
  if (status === 'PASS') {
    testResults.passed++;
    console.log(`✓ ${testName}: PASSED`);
  } else {
    testResults.failed++;
    console.log(`✗ ${testName}: FAILED - ${message}`);
  }
}

// Main test execution
async function runTests() {
  let driver;
  
  try {
    console.log('\n========================================');
    console.log('Starting Selenium Tests for Simple Web App');
    console.log('========================================\n');
    
    // Initialize WebDriver
    let options = new chrome.Options();
    // Uncomment the next line to run in headless mode
    // options.addArguments('--headless', '--disable-gpu');
    options.addArguments('--no-sandbox', '--disable-dev-shm-usage');
    
    driver = await new Builder()
      .forBrowser('chrome')
      .setChromeOptions(options)
      .build();
    
    console.log('[INFO] Chrome WebDriver initialized successfully\n');
    
    // Navigate to the application
    console.log(`[INFO] Navigating to ${TEST_URL}...\n`);
    await driver.get(TEST_URL);
    await driver.wait(until.titleIs('Simple Web Application'), TIMEOUT);
    
    // Test 1: Page Title Verification
    try {
      const title = await driver.getTitle();
      if (title === 'Simple Web Application') {
        logTest('Page Title Verification', 'PASS', `Title is "${title}"`);
      } else {
        logTest('Page Title Verification', 'FAIL', `Expected "Simple Web Application" but got "${title}"`);
      }
    } catch (error) {
      logTest('Page Title Verification', 'FAIL', error.message);
    }
    
    // Test 2: Greeting Button Click
    try {
      const greetBtn = await driver.findElement(By.id('greetBtn'));
      await greetBtn.click();
      
      const output = await driver.wait(
        until.elementLocated(By.id('greetOutput')),
        TIMEOUT
      );
      
      const outputText = await output.getText();
      if (outputText.includes('Hello') && outputText.includes('DevOps')) {
        logTest('Greeting Button Click', 'PASS', 'Greeting displayed successfully');
      } else {
        logTest('Greeting Button Click', 'FAIL', `Unexpected output: ${outputText}`);
      }
    } catch (error) {
      logTest('Greeting Button Click', 'FAIL', error.message);
    }
    
    // Test 3: Counter Increment
    try {
      const incrementBtn = await driver.findElement(By.id('incrementBtn'));
      const counterValue = await driver.findElement(By.id('counterValue'));
      
      const initialValue = await counterValue.getText();
      await incrementBtn.click();
      
      await driver.wait(async () => {
        const currentValue = await counterValue.getText();
        return currentValue !== initialValue;
      }, TIMEOUT);
      
      const finalValue = await counterValue.getText();
      if (finalValue === '1') {
        logTest('Counter Increment', 'PASS', `Counter incremented to ${finalValue}`);
      } else {
        logTest('Counter Increment', 'FAIL', `Expected counter to be 1 but got ${finalValue}`);
      }
    } catch (error) {
      logTest('Counter Increment', 'FAIL', error.message);
    }
    
    // Test 4: Counter Reset
    try {
      const resetBtn = await driver.findElement(By.id('resetBtn'));
      await resetBtn.click();
      
      const counterValue = await driver.findElement(By.id('counterValue'));
      await driver.wait(async () => {
        const value = await counterValue.getText();
        return value === '0';
      }, TIMEOUT);
      
      const finalValue = await counterValue.getText();
      if (finalValue === '0') {
        logTest('Counter Reset', 'PASS', 'Counter reset to 0 successfully');
      } else {
        logTest('Counter Reset', 'FAIL', `Expected counter to be 0 but got ${finalValue}`);
      }
    } catch (error) {
      logTest('Counter Reset', 'FAIL', error.message);
    }
    
    // Test 5: Status Message Display
    try {
      const statusMsg = await driver.findElement(By.id('statusMessage'));
      const statusText = await statusMsg.getText();
      
      if (statusText.includes('running successfully')) {
        logTest('Status Message Display', 'PASS', 'Status message displayed correctly');
      } else {
        logTest('Status Message Display', 'FAIL', `Unexpected status message: ${statusText}`);
      }
    } catch (error) {
      logTest('Status Message Display', 'FAIL', error.message);
    }
    
    // Test 6: Feedback Form Exists
    try {
      const feedbackInput = await driver.findElement(By.id('feedbackInput'));
      const submitBtn = await driver.findElement(By.id('submitFeedbackBtn'));
      
      if (feedbackInput && submitBtn) {
        logTest('Feedback Form Exists', 'PASS', 'Feedback form elements found');
      } else {
        logTest('Feedback Form Exists', 'FAIL', 'Feedback form elements not found');
      }
    } catch (error) {
      logTest('Feedback Form Exists', 'FAIL', error.message);
    }
    
    // Test 7: Custom Greeting with Name
    try {
      const nameInput = await driver.findElement(By.id('nameInput'));
      await nameInput.clear();
      await nameInput.sendKeys('TestUser');
      
      const greetBtn = await driver.findElement(By.id('greetBtn'));
      await greetBtn.click();
      
      const output = await driver.findElement(By.id('greetOutput'));
      await driver.wait(async () => {
        const text = await output.getText();
        return text.includes('TestUser');
      }, TIMEOUT);
      
      const outputText = await output.getText();
      if (outputText.includes('TestUser')) {
        logTest('Custom Greeting with Name', 'PASS', 'Custom name greeting works');
      } else {
        logTest('Custom Greeting with Name', 'FAIL', `Expected greeting with TestUser but got: ${outputText}`);
      }
    } catch (error) {
      logTest('Custom Greeting with Name', 'FAIL', error.message);
    }
    
    // Print summary
    console.log('\n========================================');
    console.log('Test Summary');
    console.log('========================================');
    console.log(`Total Tests: ${testResults.passed + testResults.failed}`);
    console.log(`Passed: ${testResults.passed}`);
    console.log(`Failed: ${testResults.failed}`);
    console.log(`Success Rate: ${((testResults.passed / (testResults.passed + testResults.failed)) * 100).toFixed(2)}%`);
    console.log('========================================\n');
    
    // Return appropriate exit code
    process.exit(testResults.failed === 0 ? 0 : 1);
    
  } catch (error) {
    console.error('[ERROR] Test execution failed:', error.message);
    process.exit(1);
  } finally {
    if (driver) {
      await driver.quit();
      console.log('[INFO] WebDriver closed');
    }
  }
}

// Execute tests
runTests().catch(error => {
  console.error('[ERROR] Unexpected error:', error);
  process.exit(1);
});
