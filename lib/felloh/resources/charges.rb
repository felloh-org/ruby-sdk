# frozen_string_literal: true

module Felloh
  module Resources
    class Charges < Base
      # Fetch a paginated list of transaction charges.
      def list(params)
        _list("/agent/charges", params)
      end

      # Auto-paginate through all charges.
      def list_all(params)
        _paginate("/agent/charges", params)
      end
    end
  end
end
