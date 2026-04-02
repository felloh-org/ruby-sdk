# frozen_string_literal: true

RSpec.describe Felloh::Resources::Batches do
  before { stub_token! }
  let(:client) { build_client }

  it "list sends POST /bank/batch" do
    stub_request(:post, "https://api.felloh.com/bank/batch")
      .to_return(status: 200, body: make_list_response([]).to_json, headers: { "Content-Type" => "application/json" })
    client.batches.list(organisation: "org-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/bank/batch")
  end

  it "get sends POST /bank/batch/:id" do
    stub_request(:post, "https://api.felloh.com/bank/batch/batch-1")
      .to_return(status: 200, body: make_single_response({ "id" => "batch-1" }).to_json, headers: { "Content-Type" => "application/json" })
    client.batches.get("batch-1")
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/bank/batch/batch-1")
  end
end
