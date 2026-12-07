const express = require('express');
const path = require('path');
const appController = require('./appController');

// Load environment variables from .env file
// Ensure your .env file has the required database credentials.
const loadEnvFile = require('./utils/envUtil');
const envVariables = loadEnvFile('./.env');

const app = express();
const PORT = envVariables.PORT || 65534;  // Adjust the PORT if needed (e.g., if you encounter a "port already occupied" error)

app.use(express.json());
app.use('/api', appController);
app.use('/', appController); // Existing static frontend and API clients.
const reactBuild = path.join(__dirname, 'frontend', 'build');
app.use(express.static(reactBuild));
app.use(express.static(path.join(__dirname, 'public')));

// ----------------------------------------------------------
// Starting the server
app.listen(PORT, () => {
    console.log(`Server running at http://localhost:${PORT}/`);
});

