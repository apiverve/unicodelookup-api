# Unicode Character Lookup API - Dart/Flutter Client

Unicode Character Lookup is a Unicode lookup API that inspects any character, symbol or hex codepoint to find its decimal value, hex notation, and UTF-16 encoding. The response also identifies the character category and supplies names for emoji.

[![pub package](https://img.shields.io/pub/v/apiverve_unicodelookup.svg)](https://pub.dev/packages/apiverve_unicodelookup)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Unicode Character Lookup API](https://apiverve.com/marketplace/unicodelookup?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_unicodelookup: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_unicodelookup/apiverve_unicodelookup.dart';

void main() async {
  final client = UnicodelookupClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'character': '👋',
      'codepoint': '1F44B'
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
    "character": "👋",
    "codepoint": "U+1F44B",
    "decimal": 128075,
    "hex": "1F44B",
    "utf16": "\\uD83D\\uDC4B",
    "category": "Emoji",
    "name": "waving hand",
    "unicodeName": "WAVING HAND SIGN",
    "cldrName": "waving hand",
    "generalCategory": "So",
    "block": "Miscellaneous Symbols and Pictographs",
    "utf8": "F0 9F 91 8B"
  }
}
```

## API Reference

- **API Home:** [Unicode Character Lookup API](https://apiverve.com/marketplace/unicodelookup?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/unicodelookup](https://docs.apiverve.com/ref/unicodelookup?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
