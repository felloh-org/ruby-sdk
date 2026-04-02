# frozen_string_literal: true

RSpec.describe Felloh::Resources::ScheduledPayments do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /payment/scheduled-payment" do
    stub_request(:post, "https://api.felloh.com/payment/scheduled-payment")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.scheduled_payments.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/payment/scheduled-payment")
  end

  it "available_tokens sends GET /payment/booking/:id/available-tokens" do
    stub_request(:get, "https://api.felloh.com/payment/booking/b-1/available-tokens")
      .to_return(status: 200, body: make_single_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.scheduled_payments.available_tokens("b-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/payment/booking/b-1/available-tokens")
  end

  it "create_payment sends POST /payment/booking/:id/payment" do
    stub_request(:post, "https://api.felloh.com/payment/booking/b-1/payment")
      .to_return(status: 200, body: make_single_response({}).to_json, headers: { "Content-Type" => "application/json" })
    client.scheduled_payments.create_payment("b-1", token: "tok-1", amount: 5000)
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/payment/booking/b-1/payment")
  end

  it "approval_link sends POST /agent/bookings/:id/approval-link" do
    stub_request(:post, "https://api.felloh.com/agent/bookings/b-1/approval-link")
      .to_return(status: 200, body: make_single_response({ "url" => "https://example.com" }).to_json, headers: { "Content-Type" => "application/json" })
    client.scheduled_payments.approval_link("b-1", amount: 5000, token: "tok-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/bookings/b-1/approval-link")
  end

  it "delete sends DELETE /payment/scheduled-payment/:id" do
    stub_request(:delete, "https://api.felloh.com/payment/scheduled-payment/sp-1")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.scheduled_payments.delete("sp-1")
    expect(WebMock).to have_requested(:delete, "https://api.felloh.com/payment/scheduled-payment/sp-1")
  end
end
