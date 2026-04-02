# frozen_string_literal: true

module Felloh
  module Resources
    class BookingComponents < Base
      # Add a component (e.g. flight, hotel) to a booking.
      def create(booking_id, params)
        _create("/agent/booking/#{booking_id}/component", params)
      end

      # Remove a component from a booking.
      def delete(booking_id, component_id)
        _remove("/agent/bookings/#{booking_id}/component/#{component_id}")
      end
    end
  end
end
