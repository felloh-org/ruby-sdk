# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Authentication", :integration do
  it "acquires a token and makes an authenticated request" do
    client = create_client
    response = client.organisations.list
    expect(response.data).to be_an(Array)
  end

  it "raises AuthenticationError with invalid credentials" do
    client = Felloh::Client.new(
      public_key: "invalid-key",
      private_key: "invalid-secret",
      base_url: SANDBOX_BASE_URL
    )

    expect { client.organisations.list }.to raise_error(Felloh::AuthenticationError)
  end
end
