# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Charges", :integration do
  let(:client) { create_client }

  it "lists charges" do
    response = client.charges.list(organisation: organisation_id, take: 5)
    expect(response.data).to be_an(Array)
  end

  it "lists charges with date range" do
    response = client.charges.list(
      organisation: organisation_id,
      date_from: "2024-01-01",
      date_to: "2025-12-31",
      take: 5
    )
    expect(response.data).to be_an(Array)
  end
end
