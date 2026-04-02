# frozen_string_literal: true

RSpec.describe Felloh::Resources::Organisations do
  before { stub_token! }

  it "list sends GET /user/organisations" do
    stub_request(:get, "https://api.felloh.com/user/organisations")
      .to_return(status: 200, body: make_single_response([{ "id" => "org-1" }]).to_json,
                 headers: { "Content-Type" => "application/json" })

    response = build_client.organisations.list
    expect(response.data).to eq([{ "id" => "org-1" }])
  end
end
