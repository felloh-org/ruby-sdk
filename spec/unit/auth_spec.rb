# frozen_string_literal: true

RSpec.describe Felloh::TokenManager do
  let(:config) { { public_key: "pub", private_key: "priv" } }
  subject(:manager) { described_class.new(config) }

  before { stub_token! }

  it "acquires a token on first call" do
    token = manager.get_token
    expect(token).to eq("test-jwt-token")
  end

  it "caches the token on subsequent calls" do
    manager.get_token
    manager.get_token
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/token").once
  end

  it "sends public_key and private_key in the body" do
    manager.get_token
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/token")
      .with(body: { public_key: "pub", private_key: "priv" })
  end

  it "force refreshes the token" do
    manager.get_token
    manager.force_refresh!
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/token").twice
  end

  it "raises AuthenticationError on 401" do
    stub_request(:post, "https://api.felloh.com/token")
      .to_return(status: 401, body: { errors: [{ message: "Invalid" }], meta: {} }.to_json,
                 headers: { "Content-Type" => "application/json" })

    expect { manager.get_token }.to raise_error(Felloh::AuthenticationError, "Invalid")
  end

  it "raises NetworkError on connection failure" do
    stub_request(:post, "https://api.felloh.com/token").to_raise(Errno::ECONNREFUSED)
    expect { manager.get_token }.to raise_error(Felloh::NetworkError)
  end

  it "uses custom base_url" do
    custom = described_class.new(config.merge(base_url: "https://sandbox.felloh.com"))
    stub_request(:post, "https://sandbox.felloh.com/token")
      .to_return(status: 200, body: TOKEN_RESPONSE.to_json,
                 headers: { "Content-Type" => "application/json" })

    token = custom.get_token
    expect(token).to eq("test-jwt-token")
  end
end
