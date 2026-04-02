# frozen_string_literal: true

module Felloh
  module Resources
    class ScheduledPayments < Base
      # Fetch a paginated list of scheduled (MOTO) payments.
      def list(params)
        _list("/payment/scheduled-payment", params)
      end

      # Auto-paginate through all scheduled payments.
      def list_all(params)
        _paginate("/payment/scheduled-payment", params)
      end

      # Fetch stored card tokens available on a booking for use in scheduled payments.
      def available_tokens(booking_id)
        @http.request(method: "GET", path: "/payment/booking/#{booking_id}/available-tokens")
      end

      # Create a new payment against a booking using a stored card token.
      def create_payment(booking_id, params)
        _update("/payment/booking/#{booking_id}/payment", params)
      end

      # Generate an approval link that a customer can use to authorise a stored-card payment.
      def approval_link(booking_id, params)
        _update("/agent/bookings/#{booking_id}/approval-link", params)
      end

      # Cancel a scheduled payment by ID.
      def delete(payment_id)
        _remove("/payment/scheduled-payment/#{payment_id}")
      end
    end
  end
end
