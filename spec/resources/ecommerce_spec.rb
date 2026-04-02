# frozen_string_literal: true

RSpec.describe Felloh::Resources::Ecommerce do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /agent/ecommerce" do
    stub_request(:post, "https://api.felloh.com/agent/ecommerce")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.ecommerce.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/ecommerce")
  end

  it "get sends GET /agent/ecommerce/:id" do
    stub_request(:get, "https://api.felloh.com/agent/ecommerce/e-1")
      .to_return(status: 200, body: make_single_response({ "id" => "e-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.ecommerce.get("e-1")
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/ecommerce/e-1")
  end

  it "create sends PUT /agent/ecommerce" do
    stub_request(:put, "https://api.felloh.com/agent/ecommerce")
      .to_return(status: 200, body: make_single_response({ "id" => "e-new" }).to_json, headers: { "Content-Type" => "application/json" })
    client.ecommerce.create(organisation: "org-1", amount: 5000)
    expect(WebMock).to have_requested(:put, "https://api.felloh.com/agent/ecommerce")
  end

  it "delete sends DELETE /agent/ecommerce/:id" do
    stub_request(:delete, "https://api.felloh.com/agent/ecommerce/e-1")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.ecommerce.delete("e-1")
    expect(WebMock).to have_requested(:delete, "https://api.felloh.com/agent/ecommerce/e-1")
  end

  it "assign sends POST /agent/ecommerce/:id/assign" do
    stub_request(:post, "https://api.felloh.com/agent/ecommerce/e-1/assign")
      .to_return(status: 200, body: make_single_response(nil).to_json, headers: { "Content-Type" => "application/json" })
    client.ecommerce.assign("e-1", booking_id: "b-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/agent/ecommerce/e-1/assign")
  end
end
