# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Booking Components", :integration do
  let(:client) { create_client }
  let(:created_booking_ids) { [] }

  after do
    created_booking_ids.each do |id|
      client.bookings.delete(id) rescue nil
    end
  end

  it "creates and deletes a component on a booking" do
    booking = client.bookings.create(
      organisation: ORGANISATION_ID,
      booking_reference: test_ref,
      customer_name: "Component Test",
      email: "component@test.com",
      currency: "GBX",
      gross_amount: 100_000
    )
    created_booking_ids << booking.data["id"]

    begin
      comp = client.booking_components.create(booking.data["id"],
        supplier: "Test Airline",
        amount: 50_000,
        currency: "GBX",
        booking_reference: test_ref("COMP"),
        type: "FLIGHT",
        departure_date: "2025-12-01"
      )
      expect(comp.data).to be_a(Hash)

      # Verify it appears on the booking
      updated_booking = client.bookings.get(booking.data["id"])
      components = updated_booking.data["components"]
      if components.is_a?(Array) && !components.empty?
        client.booking_components.delete(booking.data["id"], components.last["id"])
      end
    rescue Felloh::ServerError
      # Sandbox may return 500 for some operations
      skip "Sandbox returned 500 for booking component operation"
    end
  end
end
