# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Ecommerce", :integration do
  let(:client) { create_client }
  let(:booking) do
    client.bookings.create(
      organisation: ORGANISATION_ID,
      booking_reference: test_ref,
      customer_name: "Ecom Test",
      email: "ecom@test.com",
      currency: "GBX",
      gross_amount: 100_000
    )
  end

  after do
    client.bookings.delete(booking.data["id"]) rescue nil
  end

  it "creates, gets, lists, assigns, and deletes an ecommerce session" do
    created = client.ecommerce.create(
      customer_name: "Ecom Customer",
      email: "ecom-cust@test.com",
      organisation: ORGANISATION_ID,
      amount: 50_000,
      type: "CARD"
    )
    expect(created.data["id"]).to be_a(String)

    fetched = client.ecommerce.get(created.data["id"])
    expect(fetched.data["id"]).to eq(created.data["id"])

    listed = client.ecommerce.list(organisation: ORGANISATION_ID, take: 5)
    expect(listed.data).to be_an(Array)

    client.ecommerce.assign(created.data["id"], booking_id: booking.data["id"])

    client.ecommerce.delete(created.data["id"])
  end
end
