# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Customers", :integration do
  let(:client) { create_client }

  it "creates and lists customers" do
    begin
      created = client.customers.create(
        organisation: ORGANISATION_ID,
        customer_name: "Ruby Test Customer",
        email: "ruby-#{SecureRandom.hex(4)}@test.com",
        address_1: "123 Test Street",
        city: "London",
        county: "Greater London",
        post_code: "SW1A 1AA"
      )
      expect(created.data["id"]).to be_a(String)
    rescue Felloh::ServerError
      skip "Sandbox returned 500 for customer create"
    end

    listed = client.customers.list(organisation: ORGANISATION_ID, take: 5)
    expect(listed.data).to be_an(Array)
  end

  it "auto-paginates with list_all" do
    all = client.customers.list_all(organisation: ORGANISATION_ID).first(3)
    expect(all).to be_an(Array)
  end
end
