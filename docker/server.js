const express = require('express');

const app = express();
const PORT = 3000;

app.get('/', (req, res) => {
    res.send(`
        <h1>Welcome to DevOps Launchpad!</h1>
        <p>My first Dockerized Web Application.</p>
        <h3>CodSoft DevOps Internship - Task 1</h3>
        <p>Status: Application Running Successfully</p>
    `);
});

app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
});