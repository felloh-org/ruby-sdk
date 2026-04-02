# frozen_string_literal: true

module Felloh
  module Resources
    class Chargebacks < Base
      # Fetch a paginated list of chargebacks.
      def list(params)
        _list("/agent/chargebacks", params)
      end

      # Auto-paginate through all chargebacks.
      def list_all(params)
        _paginate("/agent/chargebacks", params)
      end
    end
  end
end
