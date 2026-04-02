# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Beneficiaries", :integration do
  let(:client) { create_client }

  it "lists beneficiaries" do
    response = client.beneficiaries.list(organisation: organisation_id, take: 5)
    expect(response.data).to be_an(Array)
  end
end
