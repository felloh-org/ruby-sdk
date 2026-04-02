# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Suppliers", :integration do
  let(:client) { create_client }

  it "creates and lists suppliers" do
    begin
      created = client.suppliers.create(
        organisation: ORGANISATION_ID,
        name: "Ruby SDK Test Supplier #{SecureRandom.hex(4)}"
      )
      expect(created.data["id"]).to be_a(String)
    rescue Felloh::ServerError
      skip "Sandbox returned 500 for supplier create"
    end

    listed = client.suppliers.list(organisation: ORGANISATION_ID, take: 5)
    expect(listed.data).to be_an(Array)
  end

  it "lists suppliers with keyword search" do
    listed = client.suppliers.list(organisation: ORGANISATION_ID, keyword: "SDK", take: 5)
    expect(listed.data).to be_an(Array)
  end
end
