# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Scheduled Payments", :integration do
  let(:client) { create_client }

  it "lists scheduled payments" do
    response = client.scheduled_payments.list(organisation: organisation_id, take: 5)
    expect(response.data).to be_an(Array)
  end

  it "fetches available tokens for a booking" do
    booking = client.bookings.create(
      organisation: organisation_id,
      booking_reference: test_ref,
      customer_name: "Token Test",
      email: "token@test.com",
      currency: "GBX",
      gross_amount: 100_000
    )

    begin
      response = client.scheduled_payments.available_tokens(booking.data["id"])
      expect(response.data).to be_an(Array)
    ensure
      client.bookings.delete(booking.data["id"]) rescue nil
    end
  end
end
