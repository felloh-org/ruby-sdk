# frozen_string_literal: true

module Felloh
  module Resources
    class ApiKeys < Base
      # Fetch all API keys for an organisation.
      def list(params)
        _update("/token/keys", params)
      end

      # Create a new API key pair. The secret_key is only returned once — store it securely.
      def create(params)
        _update("/token/key", params)
      end

      # Delete an API key by ID.
      def delete(key_id)
        _remove("/token/key/#{key_id}")
      end
    end
  end
end
