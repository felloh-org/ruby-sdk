# felloh

[![CI](https://github.com/felloh-org/ruby-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/felloh-org/ruby-sdk/actions/workflows/ci.yml)

Official Ruby SDK for the [Felloh](https://www.felloh.com) payments API.

[API Documentation](https://developers.felloh.com) | [GitHub](https://github.com/felloh-org/ruby-sdk)

## Installation

Add the GitHub Packages source and the gem to your Gemfile:

```ruby
source "https://rubygems.pkg.github.com/felloh-org" do
  gem "felloh"
end
```

You'll need to authenticate with GitHub Packages. Add this to `~/.gemrc` or use `bundle config`:

```sh
bundle config https://rubygems.pkg.github.com/felloh-org USERNAME:TOKEN
```

Where `TOKEN` is a GitHub personal access token with `read:packages` scope.

Requires Ruby 3.1 or later.

## Quick Start

```ruby
require "felloh"

client = Felloh::Client.new(
  public_key: ENV["FELLOH_PUBLIC_KEY"],
  private_key: ENV["FELLOH_PRIVATE_KEY"],
)

bookings = client.bookings.list(organisation: "your-org-id")
puts bookings.data
```

## Configuration

```ruby
client = Felloh::Client.new(
  public_key: "your-public-key",       # required
  private_key: "your-private-key",     # required
  base_url: "https://api.felloh.com",  # optional, default shown
  timeout: 30,                         # optional, request timeout in seconds
  max_retries: 2,                      # optional, retries on 5xx/network errors
  token_refresh_buffer: 60,            # optional, seconds before expiry to refresh token
  logger: ->(entry) {                  # optional, called after every request
    puts "#{entry[:method]} #{entry[:url]} #{entry[:status_code]} #{entry[:duration_ms]}ms"
  },
)
```

## Usage

### Bookings

```ruby
# List (with filters)
bookings = client.bookings.list(
  organisation: "org-id",
  keyword: "james@example.com",
  take: 20,
)

# Auto-paginate
client.bookings.list_all(organisation: "org-id").each do |booking|
  puts booking["id"]
end

# Get single
booking = client.bookings.get("booking-id")

# Create
created = client.bookings.create(
  organisation: "org-id",
  booking_reference: "REF-001",
  customer_name: "James Dean",
  email: "james@example.com",
  currency: "GBX",
  gross_amount: 100_000, # amounts in lowest denomination (pence)
)

# Update
client.bookings.update("booking-id", customer_name: "Jane Dean")

# Delete
client.bookings.delete("booking-id")
```

### Transactions

```ruby
# List with filters
transactions = client.transactions.list(
  organisation: "org-id",
  statuses: ["COMPLETE"],
  date_from: "2024-01-01",
  date_to: "2024-12-31",
)

# Refund
client.transactions.refund("transaction-id", amount: 5000)

# Complete pre-auth
client.transactions.complete("transaction-id")

# Reverse pre-auth
client.transactions.reverse("transaction-id")

# Re-assign to different booking
client.transactions.reassign("transaction-id", booking_id: "booking-id")
```

### Payment Links

```ruby
link = client.payment_links.create(
  customer_name: "John Doe",
  email: "john@example.com",
  organisation: "org-id",
  amount: 50_000,
  type: "CARD",
)
```

### Customers

```ruby
customer = client.customers.create(
  organisation: "org-id",
  customer_name: "Jane Smith",
  email: "jane@example.com",
  address_1: "123 High Street",
  city: "London",
  county: "Greater London",
  post_code: "SW1A 1AA",
)
```

### All Resources

| Resource | Property |
|---|---|
| Organisations | `client.organisations` |
| Bookings | `client.bookings` |
| Booking Components | `client.booking_components` |
| Transactions | `client.transactions` |
| Customers | `client.customers` |
| Payment Links | `client.payment_links` |
| Ecommerce | `client.ecommerce` |
| Refunds | `client.refunds` |
| Charges | `client.charges` |
| Chargebacks | `client.chargebacks` |
| Credit Notes | `client.credit_notes` |
| Suppliers | `client.suppliers` |
| Beneficiaries | `client.beneficiaries` |
| Disbursements | `client.disbursements` |
| Ledger | `client.ledger` |
| Acquirer Settlement | `client.batches` |
| API Keys | `client.api_keys` |
| Audit | `client.audit` |
| AISP | `client.aisp` |
| Scheduled Payments | `client.scheduled_payments` |
| Enums | `client.enums` |

## Pagination

All list endpoints support manual pagination via `skip` and `take` parameters:

```ruby
page = client.bookings.list(organisation: "org-id", skip: 0, take: 20)
puts page.meta["count"] # total count
```

Most resources also provide a `list_all` method that returns an `Enumerator` for automatic pagination:

```ruby
# Iterate one by one
client.bookings.list_all(organisation: "org-id").each do |booking|
  puts booking["id"]
end

# Collect all into an array
all = client.bookings.list_all(organisation: "org-id").to_a
```

## Webhook Verification

```ruby
# Returns boolean
valid = Felloh::Webhook.verify_signature(
  payload: raw_request_body,
  signature: request.headers["X-Signature"],
  secret: "your-webhook-secret",
)

# Or raise on failure
Felloh::Webhook.verify_signature!(
  payload: raw_request_body,
  signature: request.headers["X-Signature"],
  secret: "your-webhook-secret",
)
```

## Error Handling

The SDK raises typed errors for different HTTP status codes:

```ruby
begin
  client.bookings.get("non-existent")
rescue Felloh::NotFoundError => e
  puts "Booking not found"
rescue Felloh::Error => e
  puts e.status_code  # HTTP status code
  puts e.errors       # API error details
  puts e.meta         # Response metadata including request_id
end
```

| Error Class | Status Code |
|---|---|
| `Felloh::AuthenticationError` | 401 |
| `Felloh::ForbiddenError` | 403 |
| `Felloh::NotFoundError` | 404 |
| `Felloh::ValidationError` | 422 |
| `Felloh::RateLimitError` | 429 |
| `Felloh::ServerError` | 5xx |
| `Felloh::NetworkError` | Network failures |

## Logging

Pass a `logger` lambda to observe every HTTP request:

```ruby
client = Felloh::Client.new(
  public_key: "...",
  private_key: "...",
  logger: ->(entry) {
    puts "#{entry[:method]} #{entry[:url]} -> #{entry[:status_code]} (#{entry[:duration_ms]}ms)"
  },
)
```

Each entry includes `:method`, `:url`, `:status_code`, `:duration_ms`, and `:attempt` (retry count).

## Token Management

The SDK automatically handles JWT token acquisition and refresh. Tokens are cached and proactively refreshed before expiry. No manual token management is needed.

## Development

```sh
bundle install
bundle exec rake spec              # unit + resource tests
bundle exec rake spec:integration  # integration tests (requires sandbox credentials)
bundle exec rake spec:all          # all tests
```

Integration tests require a `.env` file with sandbox credentials:

```
FELLOH_PUBLIC_KEY=your-public-key
FELLOH_PRIVATE_KEY=your-private-key
FELLOH_ORGANISATION_ID=your-organisation-id
```

The tests also check for credentials in the sibling `node-sdk/.env` file for convenience.

## Other SDKs

- [Node.js SDK](https://github.com/felloh-org/node-sdk) - `npm install @felloh-org/node-sdk`
- [Python SDK](https://github.com/felloh-org/python-sdk) - `pip install felloh`
- [PHP SDK](https://github.com/felloh-org/php-sdk) - `composer require felloh/php-sdk`

## License

MIT - see [LICENSE](LICENSE) for details.
