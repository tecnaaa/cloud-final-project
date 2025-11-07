const express = require('express');
const cors = require('cors');
const fs = require('fs');
const path = require('path');

const app = express();
const port = 3000;

app.use(cors());
app.use(express.json());

// Read students data
const studentsData = JSON.parse(fs.readFileSync(path.join(__dirname, 'students.json'), 'utf8'));

// GET endpoint for students
app.get('/api/students', (req, res) => {
    res.json(studentsData);
});

app.listen(port, '0.0.0.0', () => {
    console.log(`Backend server running on port ${port}`);
});