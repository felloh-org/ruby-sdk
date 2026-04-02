# frozen_string_literal: true

module Felloh
  module Resources
    class Refunds < Base
      # Fetch a paginated list of refunds.
      def list(params)
        _list("/agent/refunds", params)
      end

      # Auto-paginate through all refunds.
      def list_all(params)
        _paginate("/agent/refunds", params)
      end

      # Authorise a pending refund using its authorisation code.
      def authorise(authorisation_code)
        _get("/agent/refunds/#{authorisation_code}/authorise")
      end

      # Decline a pending refund using its authorisation code.
      def decline(authorisation_code)
        _get("/agent/refunds/#{authorisation_code}/decline")
      end
    end
  end
end
