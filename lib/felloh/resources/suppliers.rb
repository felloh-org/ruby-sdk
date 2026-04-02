# frozen_string_literal: true

module Felloh
  module Resources
    class Suppliers < Base
      # Fetch a paginated list of suppliers.
      def list(params)
        _list("/agent/suppliers", params)
      end

      # Auto-paginate through all suppliers.
      def list_all(params)
        _paginate("/agent/suppliers", params)
      end

      # Create a new supplier.
      def create(params)
        _create("/agent/suppliers", params)
      end
    end
  end
end
