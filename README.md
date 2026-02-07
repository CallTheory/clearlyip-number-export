# ClearlyIP Number Export

Generates a `numbers.txt` file containing all your ClearlyIP phone numbers (one per line, E.164 format) for upload to services like [freecallerregistry.com](https://freecallerregistry.com).

## Prerequisites

- **curl** - for making API requests
- **jq** - for parsing JSON responses

### Installing prerequisites

Assuming **Debian/Ubuntu:**

```bash
sudo apt install curl jq
```

## Setup

1. Copy the example env file and add your ClearlyIP API key:

   ```bash
   cp .env.example .env
   ```

   Then edit `.env` and fill in your key:

   ```
   CLEARLYIP_API_KEY=your_api_key_here
   ```

   > The API key is the `keycode` listed on the ClearlyIP Locations page.

2. Make the script executable (if not already):

   ```bash
   chmod +x generate.sh
   ```

## Usage

```bash
./generate.sh
```

This will create a `numbers.txt` file in the project directory containing one phone number per line.

By default, numbers are exported **without** the `+` prefix (e.g. `18005551234`). To include the `+` prefix for full E.164 format (e.g. `+18005551234`), pass the `--e164-with-plus` flag:

```bash
./generate.sh --e164-with-plus
```

Upload that file to [freecallerregistry.com](https://freecallerregistry.com) (or similar)

## License

MIT

---

*This project was generated with the assistance of AI (Claude, Anthropic).*
