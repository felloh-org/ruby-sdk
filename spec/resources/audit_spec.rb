# frozen_string_literal: true

RSpec.describe Felloh::Resources::Audit do
  before { stub_token! }

  it "list sends POST /audit" do
    stub_request(:post, "https://api.felloh.com/audit")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    build_client.audit.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/audit")
  end
end
