# frozen_string_literal: true

module Felloh
  module Resources
    class Ecommerce < Base
      # Fetch a paginated list of ecommerce sessions.
      def list(params)
        _list("/agent/ecommerce", params)
      end

      # Auto-paginate through all ecommerce sessions.
      def list_all(params)
        _paginate("/agent/ecommerce", params)
      end

      # Fetch a single ecommerce session by ID.
      def get(ecommerce_id)
        _get("/agent/ecommerce/#{ecommerce_id}")
      end

      # Create a new ecommerce session. Amount must be in the lowest currency denomination.
      def create(params)
        _create("/agent/ecommerce", params)
      end

      # Delete an ecommerce session by ID.
      def delete(ecommerce_id)
        _remove("/agent/ecommerce/#{ecommerce_id}")
      end

      # Assign an ecommerce session to a booking.
      def assign(ecommerce_id, params)
        _update("/agent/ecommerce/#{ecommerce_id}/assign", params)
      end
    end
  end
end
