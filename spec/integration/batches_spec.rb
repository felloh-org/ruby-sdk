# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Batches", :integration do
  let(:client) { create_client }

  it "lists batches" do
    response = client.batches.list(organisation: organisation_id, take: 5)
    expect(response.data).to be_an(Array)
  end

  it "fetches a batch if any exist" do
    listed = client.batches.list(organisation: organisation_id, take: 1)
    if listed.data.length > 0
      batch = client.batches.get(listed.data[0]["id"])
      expect(batch.data["id"]).to eq(listed.data[0]["id"])
    end
  end
end
