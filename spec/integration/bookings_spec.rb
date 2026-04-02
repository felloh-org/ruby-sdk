# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Bookings", :integration do
  let(:client) { create_client }
  let(:created_ids) { [] }

  after do
    created_ids.each do |id|
      client.bookings.delete(id) rescue nil
    end
  end

  it "creates, gets, lists, updates, and deletes a booking" do
    ref = test_ref
    created = client.bookings.create(
      organisation: ORGANISATION_ID,
      booking_reference: ref,
      customer_name: "Ruby SDK Test",
      email: "ruby-sdk@test.com",
      currency: "GBX",
      gross_amount: 100_000
    )
    created_ids << created.data["id"]

    expect(created.data["id"]).to be_a(String)
    expect(created.data["booking_reference"]).to eq(ref)

    # Get
    fetched = client.bookings.get(created.data["id"])
    expect(fetched.data["id"]).to eq(created.data["id"])

    # List
    listed = client.bookings.list(organisation: ORGANISATION_ID, take: 5)
    expect(listed.data).to be_an(Array)
    expect(listed.meta["count"]).to be_a(Integer)

    # Update
    client.bookings.update(created.data["id"], customer_name: "Updated Name")
    updated = client.bookings.get(created.data["id"])
    expect(updated.data["customer_name"]).to eq("Updated Name")

    # Update reference
    new_ref = test_ref("REF")
    client.bookings.update_reference(created.data["id"], new_ref)
    refetched = client.bookings.get(created.data["id"])
    expect(refetched.data["booking_reference"]).to eq(new_ref)

    # Delete
    client.bookings.delete(created.data["id"])
    created_ids.delete(created.data["id"])
  end

  it "auto-paginates with list_all" do
    all = client.bookings.list_all(organisation: ORGANISATION_ID).first(3)
    expect(all).to be_an(Array)
  end
end
