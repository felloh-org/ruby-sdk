# frozen_string_literal: true

RSpec.describe Felloh::Resources::Beneficiaries do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /ledger/beneficiaries" do
    stub_request(:post, "https://api.felloh.com/ledger/beneficiaries")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.beneficiaries.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/ledger/beneficiaries")
  end

  it "create sends PUT /ledger/beneficiaries" do
    stub_request(:put, "https://api.felloh.com/ledger/beneficiaries")
      .to_return(status: 200, body: make_single_response({ "id" => "ben-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.beneficiaries.create(organisation: "org-1", name: "Test")
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/ledger/beneficiaries")
  end

  it "activate sends PUT /ledger/beneficiaries/:id/activate" do
    stub_request(:put, "https://api.felloh.com/ledger/beneficiaries/ben-1/activate")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.beneficiaries.activate("ben-1")
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/ledger/beneficiaries/ben-1/activate")
  end
end
