# frozen_string_literal: true

module Felloh
  module Resources
    class Batches < Base
      # Fetch a paginated list of acquirer settlement batches.
      def list(params)
        _list("/bank/batch", params)
      end

      # Auto-paginate through all settlement batches.
      def list_all(params)
        _paginate("/bank/batch", params)
      end

      # Fetch a single settlement batch by ID.
      def get(batch_id)
        _update("/bank/batch/#{batch_id}", {})
      end
    end
  end
end
