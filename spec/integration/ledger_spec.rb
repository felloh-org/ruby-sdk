# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Ledger", :integration do
  let(:client) { create_client }

  it "lists ledger entries (or raises ForbiddenError for non-managed-trust)" do
    begin
      response = client.ledger.list(organisation: ORGANISATION_ID, take: 5)
      expect(response.data).to be_an(Array)
    rescue Felloh::ForbiddenError
      # Expected for non-managed-trust organisations
    end
  end
end
