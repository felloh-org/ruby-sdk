# frozen_string_literal: true

module Felloh
  module Resources
    class Transactions < Base
      # Fetch a paginated list of transactions.
      def list(params)
        _list("/agent/transactions", params)
      end

      # Auto-paginate through all transactions matching the given filters.
      def list_all(params)
        _paginate("/agent/transactions", params)
      end

      # Fetch a single transaction by ID.
      def get(transaction_id)
        _get("/agent/transactions/#{transaction_id}")
      end

      # Issue a refund against a transaction. Amount must be in lowest denomination (e.g. pence).
      def refund(transaction_id, params)
        _update("/agent/transactions/#{transaction_id}/refund", params)
      end

      # Complete a pre-authorised transaction, capturing the held funds.
      def complete(transaction_id)
        _get("/agent/transactions/#{transaction_id}/complete")
      end

      # Reverse a pre-authorised transaction, releasing the held funds.
      def reverse(transaction_id)
        _get("/agent/transactions/#{transaction_id}/reverse")
      end

      # Re-assign a transaction to a different booking.
      def reassign(transaction_id, params)
        _update("/agent/transactions/#{transaction_id}/re-assign", params)
      end
    end
  end
end
