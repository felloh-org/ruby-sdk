# frozen_string_literal: true

module Felloh
  module Resources
    class Bookings < Base
      # Fetch a paginated list of bookings.
      def list(params)
        _list("/agent/bookings", params)
      end

      # Auto-paginate through all bookings matching the given filters.
      def list_all(params)
        _paginate("/agent/bookings", params)
      end

      # Fetch a single booking by ID.
      def get(booking_id)
        _get("/agent/bookings/#{booking_id}")
      end

      # Create a new booking. Amounts should be in the lowest currency denomination (e.g. pence).
      def create(params)
        _create("/agent/bookings", params)
      end

      # Update an existing booking. Only provided fields will be changed.
      def update(booking_id, params)
        _update("/agent/bookings/#{booking_id}", params)
      end

      # Delete a booking by ID.
      def delete(booking_id)
        _remove("/agent/bookings/#{booking_id}")
      end

      # Update only the booking reference on an existing booking.
      def update_reference(booking_id, booking_reference)
        _update("/agent/bookings/#{booking_id}/update-reference", booking_reference: booking_reference)
      end
    end
  end
end
