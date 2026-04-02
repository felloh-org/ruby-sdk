# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Payment Links", :integration do
  let(:client) { create_client }
  let(:booking) do
    client.bookings.create(
      organisation: organisation_id,
      booking_reference: test_ref,
      customer_name: "PL Test",
      email: "pl@test.com",
      currency: "GBX",
      gross_amount: 100_000
    )
  end

  after do
    client.bookings.delete(booking.data["id"]) rescue nil
  end

  it "creates, gets, lists, assigns, and deletes a payment link" do
    created = client.payment_links.create(
      customer_name: "PL Customer",
      email: "pl-cust@test.com",
      organisation: organisation_id,
      amount: 50_000,
      type: "CARD"
    )
    expect(created.data["id"]).to be_a(String)

    fetched = client.payment_links.get(created.data["id"])
    expect(fetched.data["id"]).to eq(created.data["id"])

    listed = client.payment_links.list(organisation: organisation_id, take: 5)
    expect(listed.data).to be_an(Array)

    # Assign to booking
    client.payment_links.assign(created.data["id"], booking_id: booking.data["id"])

    # Delete
    client.payment_links.delete(created.data["id"])
  end
end
