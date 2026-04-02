# frozen_string_literal: true

RSpec.describe Felloh::Resources::Disbursements do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /ledger/disbursements" do
    stub_request(:post, "https://api.felloh.com/ledger/disbursements")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.disbursements.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/ledger/disbursements")
  end

  it "get sends GET /ledger/disbursements/:id" do
    stub_request(:get, "https://api.felloh.com/ledger/disbursements/d-1")
      .to_return(status: 200, body: make_single_response({ "id" => "d-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.disbursements.get("d-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/ledger/disbursements/d-1")
  end
end
