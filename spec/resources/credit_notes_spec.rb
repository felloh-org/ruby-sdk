# frozen_string_literal: true

RSpec.describe Felloh::Resources::CreditNotes do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/credit-notes" do
    stub_request(:post, "https://api.felloh.com/agent/credit-notes")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.credit_notes.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/credit-notes")
  end

  it "get sends GET /agent/credit-notes/:id" do
    stub_request(:get, "https://api.felloh.com/agent/credit-notes/cn-1")
      .to_return(status: 200, body: make_single_response({ "id" => "cn-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.credit_notes.get("cn-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/credit-notes/cn-1")
  end
end
