# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Audit", :integration do
  let(:client) { create_client }

  it "lists audit events" do
    response = client.audit.list(organisation: ORGANISATION_ID, take: 5)
    expect(response.data).to be_an(Array)
  end
end
