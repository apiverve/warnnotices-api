# WARN Notices API - PHP Package

WARN Notices is a WARN Act notices API that searches the layoff and closure notices employers file with state labor departments, covering California, New Jersey, Ohio, Texas and Virginia. Search by company name, state and date range to get each notice's company, state, city, notice date, effective date and whether it is a closure or a layoff, while paid plans add the number of employees affected and the site's street address, county and ZIP code.

## Installation

Install via Composer:

```bash
composer require apiverve/warnnotices
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Warnnotices\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'company' => 'Genentech',
    'state' => 'TX',
    'type' => 'closure',
    'from' => '2026-01-01',
    'to' => '2026-12-31',
    'limit' => 25
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Warnnotices\Client;
use APIVerve\Warnnotices\Exceptions\APIException;
use APIVerve\Warnnotices\Exceptions\ValidationException;

try {
    $response = $client->execute(['company' => 'Genentech', 'state' => 'TX', 'type' => 'closure', 'from' => '2026-01-01', 'to' => '2026-12-31', 'limit' => 25]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "count": 1,
    "totalMatches": 1,
    "from": "2026-01-01",
    "to": "2026-12-31",
    "statesSearched": [
      "CA",
      "NJ",
      "OH",
      "TX",
      "VA"
    ],
    "notices": [
      {
        "company": "Genentech, Inc.",
        "state": "CA",
        "city": "South San Francisco",
        "noticeDate": "2026-06-26",
        "noticeDatePrecision": "day",
        "effectiveDate": "2026-07-29",
        "type": "layoff",
        "typeDetail": "Layoff Permanent",
        "employeesAffected": 103,
        "address": "1 DNA Way",
        "county": "San Mateo",
        "zip": "94080"
      }
    ]
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/warnnotices?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/warnnotices?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/warnnotices?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
