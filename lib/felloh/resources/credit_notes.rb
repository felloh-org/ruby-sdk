# frozen_string_literal: true

module Felloh
  module Resources
    class CreditNotes < Base
      # Fetch a paginated list of credit notes.
      def list(params)
        _list("/agent/credit-notes", params)
      end

      # Auto-paginate through all credit notes.
      def list_all(params)
        _paginate("/agent/credit-notes", params)
      end

      # Fetch a single credit note by ID.
      def get(credit_note_id)
        _get("/agent/credit-notes/#{credit_note_id}")
      end

      # Create a new credit note. Amount must be in the lowest currency denomination.
      def create(params)
        _create("/agent/credit-notes", params)
      end

      # Assign a credit note to a booking.
      def assign(credit_note_id, params)
        _update("/agent/credit-notes/#{credit_note_id}/assign", params)
      end
    end
  end
end
