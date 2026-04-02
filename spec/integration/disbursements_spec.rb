# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Disbursements", :integration do
  let(:client) { create_client }

  it "lists disbursements" do
    begin
      response = client.disbursements.list(organisation: ORGANISATION_ID, take: 5)
      expect(response.data).to be_an(Array)
    rescue Felloh::ServerError
      skip "Sandbox returned 500 for disbursements list"
    end
  end

  it "fetches a disbursement if any exist" do
    begin
      listed = client.disbursements.list(organisation: ORGANISATION_ID, take: 1)
      if listed.data.length > 0
        d = client.disbursements.get(listed.data[0]["id"])
        expect(d.data["id"]).to eq(listed.data[0]["id"])
      end
    rescue Felloh::ServerError
      skip "Sandbox returned 500 for disbursement operation"
    end
  end
end
