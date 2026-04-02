# frozen_string_literal: true

module Felloh
  # Main client for the Felloh payment API.
  #
  #   client = Felloh::Client.new(
  #     public_key: ENV["FELLOH_PUBLIC_KEY"],
  #     private_key: ENV["FELLOH_PRIVATE_KEY"],
  #   )
  #
  #   bookings = client.bookings.list(organisation: "your-org-id")
  #   puts bookings.data
  #
  class Client
    attr_reader :organisations, :bookings, :booking_components, :transactions,
                :customers, :payment_links, :ecommerce, :refunds, :charges,
                :chargebacks, :credit_notes, :suppliers, :beneficiaries,
                :disbursements, :ledger, :batches, :api_keys, :audit, :aisp,
                :scheduled_payments, :enums

    # @param public_key [String] Required. Your Felloh public key.
    # @param private_key [String] Required. Your Felloh private key.
    # @param base_url [String] Optional. Default: "https://api.felloh.com"
    # @param timeout [Integer] Optional. Request timeout in seconds. Default: 30
    # @param max_retries [Integer] Optional. Retries on 5xx/network errors. Default: 2
    # @param token_refresh_buffer [Integer] Optional. Seconds before expiry to refresh token. Default: 60
    # @param logger [Proc] Optional. Called after every HTTP request with a Hash of details.
    def initialize(**config)
      token_manager = TokenManager.new(config)
      http = HttpClient.new(token_manager, config)

      @organisations = Resources::Organisations.new(http)
      @bookings = Resources::Bookings.new(http)
      @booking_components = Resources::BookingComponents.new(http)
      @transactions = Resources::Transactions.new(http)
      @customers = Resources::Customers.new(http)
      @payment_links = Resources::PaymentLinks.new(http)
      @ecommerce = Resources::Ecommerce.new(http)
      @refunds = Resources::Refunds.new(http)
      @charges = Resources::Charges.new(http)
      @chargebacks = Resources::Chargebacks.new(http)
      @credit_notes = Resources::CreditNotes.new(http)
      @suppliers = Resources::Suppliers.new(http)
      @beneficiaries = Resources::Beneficiaries.new(http)
      @disbursements = Resources::Disbursements.new(http)
      @ledger = Resources::Ledger.new(http)
      @batches = Resources::Batches.new(http)
      @api_keys = Resources::ApiKeys.new(http)
      @audit = Resources::Audit.new(http)
      @aisp = Resources::Aisp.new(http)
      @scheduled_payments = Resources::ScheduledPayments.new(http)
      @enums = Resources::Enums.new(http)
    end
  end
end
