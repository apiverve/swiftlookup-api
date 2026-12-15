# SWIFT Code Lookup API - Dart/Flutter Client

SWIFT Code Lookup identifies the bank institution, branch, city, and country code behind any SWIFT or BIC code. Search by code or query by bank name to verify matching financial institutions and branch locations.

[![pub package](https://img.shields.io/pub/v/apiverve_swiftlookup.svg)](https://pub.dev/packages/apiverve_swiftlookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [SWIFT Code Lookup API](https://apiverve.com/marketplace/swiftlookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_swiftlookup: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_swiftlookup/apiverve_swiftlookup.dart';

void main() async {
  final client = SwiftlookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'swift': 'CHASUS33ARP',
      'country': 'US'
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
    "banks": [
      {
        "bank": "JPMORGAN CHASE BANK, N.A.",
        "city": "NEW YORK,NY",
        "branch": "ACCOUNT RECONCILIATION PROCESSING",
        "swift_code": "CHASUS33ARP",
        "country": "United States",
        "country_code": "US",
        "is_eu": false,
        "is_eea": false,
        "is_sepa": false,
        "bic_details": {
          "bank_code": "CHAS",
          "country_code": "US",
          "location_code": "33",
          "branch_code": "ARP",
          "bic8": "CHASUS33",
          "bic11": "CHASUS33ARP",
          "is_primary_office": false,
          "is_test_bic": false
        },
        "address": null,
        "postal_code": null,
        "formerName": null
      }
    ]
  }
}
```

## API Reference

- **API Home:** [SWIFT Code Lookup API](https://apiverve.com/marketplace/swiftlookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/swiftlookup](https://docs.apiverve.com/ref/swiftlookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
