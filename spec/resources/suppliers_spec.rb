# frozen_string_literal: true

RSpec.describe Felloh::Resources::Suppliers do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/suppliers" do
    stub_request(:post, "https://api.felloh.com/agent/suppliers")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.suppliers.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/suppliers")
  end

  it "create sends PUT /agent/suppliers" do
    stub_request(:put, "https://api.felloh.com/agent/suppliers")
      .to_return(status: 200, body: make_single_response({ "id" => "s-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.suppliers.create(organisation: "org-1", name: "Test Supplier")
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/agent/suppliers")
  end
end
