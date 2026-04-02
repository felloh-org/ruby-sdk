# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Transactions", :integration do
  let(:client) { create_client }

  it "lists transactions" do
    response = client.transactions.list(organisation: organisation_id, take: 5)
    expect(response.data).to be_an(Array)
    expect(response.meta).to include("count")
  end

  it "lists transactions with date range" do
    response = client.transactions.list(
      organisation: organisation_id,
      date_from: "2024-01-01",
      date_to: "2025-12-31",
      take: 5
    )
    expect(response.data).to be_an(Array)
  end

  it "raises NotFoundError for non-existent transaction" do
    expect { client.transactions.get("00000000-0000-0000-0000-000000000000") }
      .to raise_error(Felloh::NotFoundError)
  end

  it "fetches a transaction if any exist" do
    listed = client.transactions.list(organisation: organisation_id, take: 1)
    if listed.data.length > 0
      txn = client.transactions.get(listed.data[0]["id"])
      expect(txn.data["id"]).to eq(listed.data[0]["id"])
    end
  end
end
