# frozen_string_literal: true

RSpec.describe Felloh::Resources::Transactions do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/transactions" do
    stub_request(:post, "https://api.felloh.com/agent/transactions")
      .to_return(status: 200, body: make_list_response([]).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.transactions.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/transactions")
  end

  it "get sends GET /agent/transactions/:id" do
    stub_request(:get, "https://api.felloh.com/agent/transactions/t-1")
      .to_return(status: 200, body: make_single_response({ "id" => "t-1" }).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.transactions.get("t-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/transactions/t-1")
  end

  it "refund sends POST /agent/transactions/:id/refund" do
    stub_request(:post, "https://api.felloh.com/agent/transactions/t-1/refund")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.transactions.refund("t-1", amount: 5000)
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/transactions/t-1/refund")
  end

  it "complete sends GET /agent/transactions/:id/complete" do
    stub_request(:get, "https://api.felloh.com/agent/transactions/t-1/complete")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.transactions.complete("t-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/transactions/t-1/complete")
  end

  it "reverse sends GET /agent/transactions/:id/reverse" do
    stub_request(:get, "https://api.felloh.com/agent/transactions/t-1/reverse")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.transactions.reverse("t-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/transactions/t-1/reverse")
  end

  it "reassign sends POST /agent/transactions/:id/re-assign" do
    stub_request(:post, "https://api.felloh.com/agent/transactions/t-1/re-assign")
      .to_return(status: 200, body: make_single_response(nil).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.transactions.reassign("t-1", booking_id: "b-2")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/transactions/t-1/re-assign")
  end
end
