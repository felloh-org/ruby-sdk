# frozen_string_literal: true

module Felloh
  module Resources
    class Organisations < Base
      # Fetch all organisations accessible with your API credentials.
      def list
        @http.request(method: "GET", path: "/user/organisations")
      end
    end
  end
end
