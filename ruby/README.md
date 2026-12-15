# WARN Notices API - Ruby Gem

WARN Notices is a WARN Act notices API that searches the layoff and closure notices employers file with state labor departments, covering California, New Jersey, Ohio, Texas and Virginia. Search by company name, state and date range to get each notice's company, state, city, notice date, effective date and whether it is a closure or a layoff, while paid plans add the number of employees affected and the site's street address, county and ZIP code.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_warnnotices'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_warnnotices
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_warnnotices'

# Initialize the client
client = APIVerve::Warnnotices::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  company: "Genentech",
  state: "TX",
  type: "closure",
  from: "2026-01-01",
  to: "2026-12-31",
  limit: 25
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ company: "Genentech", state: "TX", type: "closure", from: "2026-01-01", to: "2026-12-31", limit: 25 })
  puts response["data"]
rescue APIVerve::Warnnotices::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Warnnotices::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Warnnotices::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/warnnotices?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/warnnotices?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/warnnotices?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
