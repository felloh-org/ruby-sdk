# frozen_string_literal: true

module Felloh
  module Resources
    class Audit < Base
      # Fetch a paginated list of audit events.
      def list(params)
        _list("/audit", params)
      end

      # Auto-paginate through all audit events.
      def list_all(params)
        _paginate("/audit", params)
      end
    end
  end
end
