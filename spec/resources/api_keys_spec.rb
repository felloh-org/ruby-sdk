# frozen_string_literal: true

RSpec.describe Felloh::Resources::ApiKeys do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /token/keys" do
    stub_request(:post, "https://api.felloh.com/token/keys")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.api_keys.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/token/keys")
  end

  it "create sends POST /token/key" do
    stub_request(:post, "https://api.felloh.com/token/key")
      .to_return(status: 200, body: make_single_response({ "id" => "key-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.api_keys.create(organisation: "org-1", name: "Test Key")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/token/key")
  end

  it "delete sends DELETE /token/key/:id" do
    stub_request(:delete, "https://api.felloh.com/token/key/key-1")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.api_keys.delete("key-1")
    expect(WebMock).to have_requested(:delete, "https://api.felloh.com/token/key/key-1")
  end
end
