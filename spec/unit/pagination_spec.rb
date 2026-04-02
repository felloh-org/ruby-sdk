# frozen_string_literal: true

RSpec.describe Felloh::Paginator do
  before { stub_token! }

  it "iterates through multiple pages" do
    page1 = (1..25).map { |i| { "id" => "b-#{i}" } }
    page2 = [{ "id" => "b-26" }, { "id" => "b-27" }]

    stub_request(:post, "https://api.felloh.com/agent/bookings")
      .with(body: hash_including("skip" => 0, "take" => 25))
      .to_return(status: 200, body: make_list_response(page1, count: 27).to_json,
                 headers: { "Content-Type" => "application/json" })

    stub_request(:post, "https://api.felloh.com/agent/bookings")
      .with(body: hash_including("skip" => 25, "take" => 25))
      .to_return(status: 200, body: make_list_response(page2, count: 27).to_json,
                 headers: { "Content-Type" => "application/json" })

    client = build_client
    all = client.bookings.list_all(organisation: "org-1").to_a
    expect(all.length).to eq(27)
    expect(all.first["id"]).to eq("b-1")
    expect(all.last["id"]).to eq("b-27")
  end

  it "handles single page results" do
    page = [{ "id" => "b-1" }]

    stub_request(:post, "https://api.felloh.com/agent/bookings")
      .to_return(status: 200, body: make_list_response(page).to_json,
                 headers: { "Content-Type" => "application/json" })

    client = build_client
    all = client.bookings.list_all(organisation: "org-1").to_a
    expect(all.length).to eq(1)
  end

  it "handles empty results" do
    stub_request(:post, "https://api.felloh.com/agent/bookings")
      .to_return(status: 200, body: make_list_response([]).to_json,
                 headers: { "Content-Type" => "application/json" })

    client = build_client
    all = client.bookings.list_all(organisation: "org-1").to_a
    expect(all).to be_empty
  end
end
