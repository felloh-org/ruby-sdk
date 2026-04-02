# frozen_string_literal: true

RSpec.describe Felloh::Resources::Enums do
  before { stub_token! }

  it "list sends GET /enums" do
    stub_request(:get, "https://api.felloh.com/enums")
      .to_return(status: 200, body: make_single_response({ "currencies" => [] }).to_json, headers: { "Content-Type" => "application/json" })
    response = build_client.enums.list
    expect(response.data).to include("currencies")
  end
end
