# frozen_string_literal: true

module Felloh
  module Resources
    class Aisp < Base
      # Fetch all bank accounts linked to an organisation via AISP.
      def accounts(organisation)
        @http.request(method: "GET", path: "/aisp/accounts", query: { "organisation" => organisation })
      end

      # Fetch a paginated list of bank transactions.
      def transactions(params)
        _list("/aisp/transactions", params)
      end

      # Fetch aggregate statistics for an organisation's linked bank accounts.
      def statistics(organisation)
        @http.request(method: "GET", path: "/aisp/statistics", query: { "organisation" => organisation })
      end
    end
  end
end
