# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Logger", :integration do
  it "receives real request details" do
    entries = []
    client = Felloh::Client.new(
      public_key: IntegrationConfig.public_key,
      private_key: IntegrationConfig.private_key,
      base_url: SANDBOX_BASE_URL,
      logger: ->(entry) { entries << entry }
    )

    client.enums.list

    # At least the token request + the enums request
    enum_entry = entries.find { |e| e[:url]&.include?("/enums") }
    expect(enum_entry).not_to be_nil
    expect(enum_entry[:method]).to eq("GET")
    expect(enum_entry[:status_code]).to eq(200)
    expect(enum_entry[:duration_ms]).to be_a(Numeric)
    expect(enum_entry[:attempt]).to eq(0)
  end
end
