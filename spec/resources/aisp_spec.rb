# frozen_string_literal: true

RSpec.describe Felloh::Resources::Aisp do
  before { stub_token! }
  let(:client) { build_client }

  it "accounts sends GET /aisp/accounts" do
    stub_request(:get, "https://api.felloh.com/aisp/accounts?organisation=org-1")
      .to_return(status: 200, body: make_single_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.aisp.accounts("org-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/aisp/accounts?organisation=org-1")
  end

  it "transactions sends POST /aisp/transactions" do
    stub_request(:post, "https://api.felloh.com/aisp/transactions")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.aisp.transactions(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/aisp/transactions")
  end

  it "statistics sends GET /aisp/statistics" do
    stub_request(:get, "https://api.felloh.com/aisp/statistics?organisation=org-1")
      .to_return(status: 200, body: make_single_response({}).to_json, headers: { "Content-Type" => "application/json" })
    client.aisp.statistics("org-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/aisp/statistics?organisation=org-1")
  end
end
