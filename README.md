# Currency Converter CLI

A command-line currency converter built with Dart.

The application fetches exchange rates from a remote JSON API using asynchronous requests (`Future`), decodes the JSON response into Dart model classes, and converts currencies directly from the terminal.

## Features

* Fetches live exchange rates from an API
* Parses JSON into Dart classes
* Uses async/await and Future for network requests
* Converts between different currencies from the command line
* Handles invalid currency codes

## Usage

Run the application from the terminal:

```bash
dart run bin/currency_converter.dart -- 50 USD EUR
```

Example output:

```text
50 USD = 42.73 EUR
```

Where:

* `50` — amount to convert
* `USD` — source currency
* `EUR` — target currency
