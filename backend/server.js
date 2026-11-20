const express = require('express');
const dotenv = require('dotenv');
const path = require('path');

dotenv.config();

const app = express();

const PORT = process.env.PORT || 3000;

// Middleware
app.use(express.json());

// Servir frontend23
app.use(express.static(
    path.join(__dirname, '../frontend')
));

// API
app.get('/api', (req, res) => {
    res.json({
        message: 'Hello, World!'
    });
});


// Iniciar servidor
app.listen(PORT, () => {
    console.log(`Servidor iniciado em http://localhost:${PORT}`);
});