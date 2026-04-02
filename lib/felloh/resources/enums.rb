# frozen_string_literal: true

module Felloh
  module Resources
    class Enums < Base
      # Fetch all available enum values (currencies, statuses, transaction types, etc.).
      def list
        _get("/enums")
      end
    end
  end
end
