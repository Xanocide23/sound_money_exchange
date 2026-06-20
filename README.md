# Sound Money Exchange

Rails 8 + Hotwire site for Sound Money Exchange in Fayetteville, AR.

This branch wires in the public marketing site and the hero spot-price ticker.
The back-office inventory, transactions, and Zoho CRM integration are still
planned work, not implemented here.

## Stack

- Rails 8.1
- Importmap + Turbo + Stimulus
- Propshaft
- SQLite in this generated app
- Solid Cache / Solid Queue / Solid Cable

## Setup

```bash
bundle install
bin/rails db:prepare
bin/dev
```

Visit `http://localhost:3000`.

## Spot Prices

`Metals::SpotFetcher` currently returns indicative placeholder values and marks
the JSON feed as `live: false`. Do not present these values as authoritative live
prices until a metal-price provider is connected.

To go live, add provider credentials:

```bash
bin/rails credentials:edit
```

```yaml
metals:
  provider_api_key: xxxxxxxx
```

Then implement the provider-specific API call in
`app/services/metals/spot_fetcher.rb`.

## Tests

```bash
bin/rails test
```
