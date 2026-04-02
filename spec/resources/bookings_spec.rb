# frozen_string_literal: true

RSpec.describe Felloh::Resources::Bookings do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/bookings" do
    stub_request(:post, "https://api.felloh.com/agent/bookings")
      .to_return(status: 200, body: make_list_response([]).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.bookings.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/bookings")
  end

  it "get sends GET /agent/bookings/:id" do
    stub_request(:get, "https://api.felloh.com/agent/bookings/b-1")
      .to_return(status: 200, body: make_single_response({ "id" => "b-1" }).to_json,
                 headers: { "Content-Type" => "application/json" })

    response = client.bookings.get("b-1")
    expect(response.data["id"]).to eq("b-1")
  end

  it "create sends PUT /agent/bookings" do
    stub_request(:put, "https://api.felloh.com/agent/bookings")
      .to_return(status: 200, body: make_single_response({ "id" => "b-new" }).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.bookings.create(organisation: "org-1", booking_reference: "REF")
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/agent/bookings")
  end

  it "update sends POST /agent/bookings/:id" do
    stub_request(:post, "https://api.felloh.com/agent/bookings/b-1")
      .to_return(status: 200, body: make_single_response({ "id" => "b-1" }).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.bookings.update("b-1", customer_name: "New Name")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/bookings/b-1")
  end

  it "delete sends DELETE /agent/bookings/:id" do
    stub_request(:delete, "https://api.felloh.com/agent/bookings/b-1")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.bookings.delete("b-1")
    expect(WebMock).to have_requested(:delete, "https://api.felloh.com/agent/bookings/b-1")
  end

  it "update_reference sends POST /agent/bookings/:id/update-reference" do
    stub_request(:post, "https://api.felloh.com/agent/bookings/b-1/update-reference")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.bookings.update_reference("b-1", "NEW-REF")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/bookings/b-1/update-reference")
      .with(body: { booking_reference: "NEW-REF" })
  end
end
