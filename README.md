# ClearlyIP Number Export

Exports your ClearlyIP phone numbers for upload to services like [freecallerregistry.com](https://freecallerregistry.com). Outputs either a plain `numbers.txt` (one per line) or a `numbers.csv` with a display name column.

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

   Then edit `.env` and fill in your key and optional display name:

   ```
   CLEARLYIP_API_KEY=your_api_key_here
   DISPLAY_NAME=
   ```

   > The API key is the `keycode` listed on the ClearlyIP Locations page.
   >
   > `DISPLAY_NAME` is optional. When set, the script outputs a `numbers.csv` with two columns (`Phone Number`, `Display Name`) instead of a plain `numbers.txt`.

2. Make the script executable (if not already):

   ```bash
   chmod +x generate.sh
   ```

## Usage

```bash
./generate.sh
```

By default, numbers are exported in **10-digit US format** (no country code), e.g. `3047073007`.

### Number format flags

| Flag | Format | Example |
|------|--------|---------|
| *(none)* | 10-digit US | `3047073007` |
| `--e164` | E.164 (no plus) | `13047073007` |
| `--e164-with-plus` | E.164 with plus | `+13047073007` |

```bash
./generate.sh --e164
./generate.sh --e164-with-plus
```

### Output format

- **Without `DISPLAY_NAME`** — outputs `numbers.txt` (one number per line).
- **With `DISPLAY_NAME`** — outputs `numbers.csv` with a header row:
  ```
  Phone Number,Display Name
  3047073007,My Company
  ```

Upload the resulting file to [freecallerregistry.com](https://freecallerregistry.com) (or similar).

## License

MIT

---

*This project was generated with the assistance of AI (Claude, Anthropic).*
