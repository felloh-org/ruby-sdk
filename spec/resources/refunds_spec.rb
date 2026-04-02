# frozen_string_literal: true

RSpec.describe Felloh::Resources::Refunds do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/refunds" do
    stub_request(:post, "https://api.felloh.com/agent/refunds")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.refunds.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/refunds")
  end

  it "authorise sends GET /agent/refunds/:code/authorise" do
    stub_request(:get, "https://api.felloh.com/agent/refunds/AUTH-1/authorise")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.refunds.authorise("AUTH-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/refunds/AUTH-1/authorise")
  end

  it "decline sends GET /agent/refunds/:code/decline" do
    stub_request(:get, "https://api.felloh.com/agent/refunds/AUTH-1/decline")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.refunds.decline("AUTH-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/refunds/AUTH-1/decline")
  end
end
