# frozen_string_literal: true

module Felloh
  module Resources
    class Disbursements < Base
      # Fetch a paginated list of disbursements.
      def list(params)
        _list("/ledger/disbursements", params)
      end

      # Auto-paginate through all disbursements.
      def list_all(params)
        _paginate("/ledger/disbursements", params)
      end

      # Fetch a single disbursement by ID.
      def get(disbursement_id)
        _get("/ledger/disbursements/#{disbursement_id}")
      end
    end
  end
end
