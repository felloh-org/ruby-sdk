# frozen_string_literal: true

require "openssl"
require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Webhooks", :integration do
  let(:secret) { "whsec_test_#{SecureRandom.hex(16)}" }
  let(:payload) { '{"event":"booking.created","data":{"id":"b-1"}}' }
  let(:valid_signature) { OpenSSL::HMAC.hexdigest("SHA256", secret, payload) }

  it "verifies a valid signature" do
    expect(Felloh::Webhook.verify_signature(
      payload: payload, signature: valid_signature, secret: secret
    )).to be true
  end

  it "rejects an invalid signature" do
    expect(Felloh::Webhook.verify_signature(
      payload: payload, signature: "invalid", secret: secret
    )).to be false
  end

  it "rejects with a different secret" do
    expect(Felloh::Webhook.verify_signature(
      payload: payload, signature: valid_signature, secret: "wrong"
    )).to be false
  end

  it "rejects tampered payloads" do
    tampered = payload.sub("b-1", "b-999")
    expect(Felloh::Webhook.verify_signature(
      payload: tampered, signature: valid_signature, secret: secret
    )).to be false
  end
end
