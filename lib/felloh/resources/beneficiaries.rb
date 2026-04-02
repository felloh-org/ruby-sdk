# frozen_string_literal: true

module Felloh
  module Resources
    class Beneficiaries < Base
      # Fetch a paginated list of beneficiaries (bank accounts for disbursements).
      def list(params)
        _list("/ledger/beneficiaries", params)
      end

      # Auto-paginate through all beneficiaries.
      def list_all(params)
        _paginate("/ledger/beneficiaries", params)
      end

      # Create a new beneficiary bank account.
      def create(params)
        _create("/ledger/beneficiaries", params)
      end

      # Activate an inactive beneficiary, enabling it to receive disbursements.
      def activate(beneficiary_id)
        _create("/ledger/beneficiaries/#{beneficiary_id}/activate", {})
      end
    end
  end
end
