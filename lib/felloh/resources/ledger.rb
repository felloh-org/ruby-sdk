# frozen_string_literal: true

module Felloh
  module Resources
    class Ledger < Base
      # Fetch a paginated list of ledger entries. Only available for managed trust accounts.
      def list(params)
        _list("/ledger", params)
      end

      # Auto-paginate through all ledger entries.
      def list_all(params)
        _paginate("/ledger", params)
      end
    end
  end
end
