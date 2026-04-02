# frozen_string_literal: true

require "openssl"

module Felloh
  module Webhook
    module_function

    # Verify a Felloh webhook signature using HMAC-SHA256 with timing-safe comparison.
    # Returns true if the signature is valid, false otherwise.
    def verify_signature(payload:, signature:, secret:)
      expected = OpenSSL::HMAC.hexdigest("SHA256", secret, payload)
      return false if expected.length != signature.length

      OpenSSL.fixed_length_secure_compare(expected, signature)
    end

    # Verify a Felloh webhook signature, raising WebhookSignatureError if invalid.
    def verify_signature!(payload:, signature:, secret:)
      unless verify_signature(payload: payload, signature: signature, secret: secret)
        raise WebhookSignatureError, "Webhook signature verification failed"
      end
    end
  end
end
