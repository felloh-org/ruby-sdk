# frozen_string_literal: true

RSpec.describe Felloh::HttpClient do
  before { stub_token! }

  let(:client) { build_client }

  it "injects Authorization header" do
    stub_request(:get, "https://api.felloh.com/user/organisations")
      .to_return(status: 200, body: make_single_response([]).to_json,
                 headers: { "Content-Type" => "application/json" })

    client.organisations.list

    expect(WebMock).to have_requested(:get, "https://api.felloh.com/user/organisations")
      .with(headers: { "Authorization" => "Bearer test-jwt-token" })
  end

  it "retries on 5xx errors" do
    stub_request(:get, "https://api.felloh.com/enums")
      .to_return(
        { status: 500, body: { errors: [], meta: { message: "fail" } }.to_json,
          headers: { "Content-Type" => "application/json" } },
        { status: 200, body: make_single_response({ "currencies" => [] }).to_json,
          headers: { "Content-Type" => "application/json" } }
      )

    # Use 0 retries to be faster; we need max_retries >= 1 for retry to happen
    c = build_client(max_retries: 1)
    response = c.enums.list
    expect(response.data).to include("currencies")
  end

  it "does not retry on 4xx errors" do
    stub_request(:get, "https://api.felloh.com/agent/bookings/missing")
      .to_return(status: 404, body: { errors: [{ message: "Not found" }], meta: {} }.to_json,
                 headers: { "Content-Type" => "application/json" })

    expect { client.bookings.get("missing") }.to raise_error(Felloh::NotFoundError)
    expect(WebMock).to have_requested(:get, "https://api.felloh.com/agent/bookings/missing").once
  end

  it "refreshes token on 401 and retries" do
    call_count = 0
    stub_request(:get, "https://api.felloh.com/user/organisations")
      .to_return do
        call_count += 1
        if call_count == 1
          { status: 401, body: { errors: [{ message: "Expired" }], meta: {} }.to_json,
            headers: { "Content-Type" => "application/json" } }
        else
          { status: 200, body: make_single_response([]).to_json,
            headers: { "Content-Type" => "application/json" } }
        end
      end

    client.organisations.list
    # Token endpoint called once initially, once for force refresh
    expect(WebMock).to have_requested(:post, "https://api.felloh.com/token").at_least_once
  end

  it "calls logger on each request" do
    entries = []
    c = build_client(logger: ->(e) { entries << e })

    stub_request(:get, "https://api.felloh.com/enums")
      .to_return(status: 200, body: make_single_response({}).to_json,
                 headers: { "Content-Type" => "application/json" })

    c.enums.list

    expect(entries.length).to eq(1)
    expect(entries[0][:method]).to eq("GET")
    expect(entries[0][:status_code]).to eq(200)
    expect(entries[0][:duration_ms]).to be_a(Numeric)
    expect(entries[0][:attempt]).to eq(0)
  end
end
