# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Refunds", :integration do
  let(:client) { create_client }

  it "lists refunds" do
    response = client.refunds.list(organisation: ORGANISATION_ID, take: 5)
    expect(response.data).to be_an(Array)
  end
end
