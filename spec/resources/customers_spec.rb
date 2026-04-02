# frozen_string_literal: true

RSpec.describe Felloh::Resources::Customers do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/customers" do
    stub_request(:post, "https://api.felloh.com/agent/customers")
      .to_return(status: 200, body: make_list_response([]).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.customers.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/customers")
  end

  it "create sends PUT /agent/customers" do
    stub_request(:put, "https://api.felloh.com/agent/customers")
      .to_return(status: 200, body: make_single_response({ "id" => "cust-1" }).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.customers.create(organisation: "org-1", customer_name: "Jane")
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/agent/customers")
  end
end
