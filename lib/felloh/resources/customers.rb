# frozen_string_literal: true

module Felloh
  module Resources
    class Customers < Base
      # Fetch a paginated list of customers.
      def list(params)
        _list("/agent/customers", params)
      end

      # Auto-paginate through all customers matching the given filters.
      def list_all(params)
        _paginate("/agent/customers", params)
      end

      # Create a new customer record.
      def create(params)
        _create("/agent/customers", params)
      end
    end
  end
end
