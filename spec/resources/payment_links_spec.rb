# frozen_string_literal: true

RSpec.describe Felloh::Resources::PaymentLinks do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/payment-links" do
    stub_request(:post, "https://api.felloh.com/agent/payment-links")
      .to_return(status: 200, body: make_list_response([]).to_json,
                 headers: { "Content-Type" => "application/json" })
    client.payment_links.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/payment-links")
  end

  it "get sends GET /agent/payment-links/:id" do
    stub_request(:get, "https://api.felloh.com/agent/payment-links/pl-1")
      .to_return(status: 200, body: make_single_response({ "id" => "pl-1" }).to_json,
                 headers: { "Content-Type" => "application/json" })
    client.payment_links.get("pl-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/payment-links/pl-1")
  end

  it "create sends PUT /agent/payment-links" do
    stub_request(:put, "https://api.felloh.com/agent/payment-links")
      .to_return(status: 200, body: make_single_response({ "id" => "pl-new" }).to_json,
                 headers: { "Content-Type" => "application/json" })
    client.payment_links.create(organisation: "org-1", amount: 5000)
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/agent/payment-links")
  end

  it "delete sends DELETE /agent/payment-links/:id" do
    stub_request(:delete, "https://api.felloh.com/agent/payment-links/pl-1")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })
    client.payment_links.delete("pl-1")
    expect(WebMock).to have_requested(:delete, "https://api.felloh.com/agent/payment-links/pl-1")
  end

  it "assign sends POST /agent/payment-links/:id/assign" do
    stub_request(:post, "https://api.felloh.com/agent/payment-links/pl-1/assign")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })
    client.payment_links.assign("pl-1", booking_id: "b-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/payment-links/pl-1/assign")
  end
end
