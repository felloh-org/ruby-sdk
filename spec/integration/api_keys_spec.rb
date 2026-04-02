# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "API Keys", :integration do
  let(:client) { create_client }

  it "lists API keys" do
    listed = client.api_keys.list(organisation: organisation_id)
    expect(listed.data).to be_an(Array)
  end

  it "creates an API key" do
    created = client.api_keys.create(organisation: organisation_id, name: "Ruby SDK Test Key")
    expect(created.data).to be_a(Hash)

    # Attempt cleanup - sandbox may not support delete
    key_id = created.data["id"] || created.data["public_key"]
    begin
      client.api_keys.delete(key_id) if key_id
    rescue Felloh::Error
      # Cleanup failure is acceptable in sandbox
    end
  end
end
