/**
 * WARN Notices API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the WARN Notices API.
 * API Documentation: https://docs.apiverve.com/ref/warnnotices
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/warnnotices';

/**
 * Make a GET request to the WARN Notices API
 */
async function callWARNNoticesAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            company: &#x27;Genentech&#x27;,
            state: &#x27;TX&#x27;,
            type: &#x27;closure&#x27;,
            from: &#x27;2026-01-01&#x27;,
            to: &#x27;2026-12-31&#x27;,
            limit: 25
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callWARNNoticesAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });
