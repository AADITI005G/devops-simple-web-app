const express = require('express');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;

// Serve static files from the public directory
app.use(express.static(path.join(__dirname, 'public')));
app.use(express.json());

// Route for home page
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// API endpoint to demonstrate functionality
app.get('/api/greeting', (req, res) => {
  const name = req.query.name || 'World';
  res.json({ message: `Hello, ${name}! Welcome to the simple web application.` });
});

// API endpoint for counter
app.post('/api/counter', (req, res) => {
  const value = req.body.value || 0;
  res.json({ counter: value + 1 });
});

// API endpoint for feedback
app.post('/api/feedback', (req, res) => {
  const feedback = req.body.feedback || '';
  if (feedback.trim()) {
    res.json({ success: true, message: 'Feedback received successfully' });
  } else {
    res.status(400).json({ success: false, message: 'Feedback cannot be empty' });
  }
});

app.listen(PORT, () => {
  console.log(`Server is running on http://localhost:${PORT}`);
});
