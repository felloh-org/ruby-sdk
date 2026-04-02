# Changelog

## 0.1.0

- Initial release
- Full API coverage: bookings, transactions, payment links, ecommerce, customers, refunds, charges, chargebacks, credit notes, suppliers, beneficiaries, disbursements, ledger, batches, API keys, audit, AISP, scheduled payments, enums
- Automatic JWT token management with proactive refresh
- Automatic retry with exponential backoff on 5xx and network errors
- Auto-pagination via `list_all` with `Enumerable` support
- Webhook signature verification (HMAC-SHA256)
- Typed error classes for all HTTP status codes
- Request logging callback
