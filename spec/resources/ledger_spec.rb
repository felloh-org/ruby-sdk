# frozen_string_literal: true

RSpec.describe Felloh::Resources::Ledger do
  before { stub_token! }

  it "list sends POST /ledger" do
    stub_request(:post, "https://api.felloh.com/ledger")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    build_client.ledger.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/ledger")
  end
end
