/**
 * Basic Example - WARN Notices API
 *
 * This example demonstrates how to use the WARN Notices API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const warnnoticesAPI = require('../index.js');

// Initialize the API client
const api = new warnnoticesAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
var query = {
  company: "Genentech",
  state: "TX",
  type: "closure",
  from: "2026-01-01",
  to: "2026-12-31",
  limit: 25
};

// Make the API request using callback
console.log('Making request to WARN Notices API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});
