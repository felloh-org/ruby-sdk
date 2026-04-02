# frozen_string_literal: true

RSpec.describe Felloh::Resources::Charges do
  before { stub_token! }

  it "list sends POST /agent/charges" do
    stub_request(:post, "https://api.felloh.com/agent/charges")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    build_client.charges.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/charges")
  end
end
