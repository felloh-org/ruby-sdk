# frozen_string_literal: true

module Felloh
  module Resources
    class PaymentLinks < Base
      # Fetch a paginated list of payment links.
      def list(params)
        _list("/agent/payment-links", params)
      end

      # Auto-paginate through all payment links matching the given filters.
      def list_all(params)
        _paginate("/agent/payment-links", params)
      end

      # Fetch a single payment link by ID.
      def get(payment_link_id)
        _get("/agent/payment-links/#{payment_link_id}")
      end

      # Create a new payment link. Amount must be in the lowest currency denomination (e.g. pence).
      def create(params)
        _create("/agent/payment-links", params)
      end

      # Delete a payment link by ID.
      def delete(payment_link_id)
        _remove("/agent/payment-links/#{payment_link_id}")
      end

      # Assign an existing payment link to a booking.
      def assign(payment_link_id, params)
        _update("/agent/payment-links/#{payment_link_id}/assign", params)
      end
    end
  end
end
