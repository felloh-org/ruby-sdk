# frozen_string_literal: true

RSpec.describe Felloh::Resources::BookingComponents do
  before { stub_token! }
  let(:client) { build_client }

  it "create sends PUT /agent/booking/:id/component" do
    stub_request(:put, "https://api.felloh.com/agent/booking/b-1/component")
      .to_return(status: 200, body: make_single_response({ "id" => "c-1" }).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.booking_components.create("b-1", supplier: "Airline", amount: 5000)
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/agent/booking/b-1/component")
  end

  it "delete sends DELETE /agent/bookings/:bid/component/:cid" do
    stub_request(:delete, "https://api.felloh.com/agent/bookings/b-1/component/c-1")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.booking_components.delete("b-1", "c-1")
    expect(WebMock).to have_requested(:delete, "https://api.felloh.com/agent/bookings/b-1/component/c-1")
  end
end
