# WARN Notices API - Dart/Flutter Client

WARN Notices is a WARN Act notices API that searches the layoff and closure notices employers file with state labor departments, covering California, New Jersey, Ohio, Texas and Virginia. Search by company name, state and date range to get each notice's company, state, city, notice date, effective date and whether it is a closure or a layoff, while paid plans add the number of employees affected and the site's street address, county and ZIP code.

[![pub package](https://img.shields.io/pub/v/apiverve_warnnotices.svg)](https://pub.dev/packages/apiverve_warnnotices)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [WARN Notices API](https://apiverve.com/marketplace/warnnotices?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_warnnotices: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_warnnotices/apiverve_warnnotices.dart';

void main() async {
  final client = WarnnoticesClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'company': 'Genentech',
      'state': 'TX',
      'type': 'closure',
      'from': '2026-01-01',
      'to': '2026-12-31',
      'limit': 25
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [WARN Notices API](https://apiverve.com/marketplace/warnnotices?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/warnnotices](https://docs.apiverve.com/ref/warnnotices?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
