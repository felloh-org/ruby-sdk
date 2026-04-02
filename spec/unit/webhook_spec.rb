# frozen_string_literal: true

require "openssl"

RSpec.describe Felloh::Webhook do
  let(:secret) { "whsec_test_secret" }
  let(:payload) { '{"event":"booking.created","data":{"id":"b-1"}}' }
  let(:valid_signature) { OpenSSL::HMAC.hexdigest("SHA256", secret, payload) }

  describe ".verify_signature" do
    it "returns true for a valid signature" do
      expect(described_class.verify_signature(
        payload: payload, signature: valid_signature, secret: secret
      )).to be true
    end

    it "returns false for an invalid signature" do
      expect(described_class.verify_signature(
        payload: payload, signature: "invalid", secret: secret
      )).to be false
    end

    it "returns false with a different secret" do
      expect(described_class.verify_signature(
        payload: payload, signature: valid_signature, secret: "wrong-secret"
      )).to be false
    end

    it "returns false when payload is tampered" do
      tampered = payload.sub("b-1", "b-999")
      expect(described_class.verify_signature(
        payload: tampered, signature: valid_signature, secret: secret
      )).to be false
    end
  end

  describe ".verify_signature!" do
    it "does not raise for a valid signature" do
      expect {
        described_class.verify_signature!(payload: payload, signature: valid_signature, secret: secret)
      }.not_to raise_error
    end

    it "raises WebhookSignatureError for an invalid signature" do
      expect {
        described_class.verify_signature!(payload: payload, signature: "bad", secret: secret)
      }.to raise_error(Felloh::WebhookSignatureError)
    end
  end
end
