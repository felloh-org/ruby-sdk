# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "AISP", :integration do
  let(:client) { create_client }

  it "fetches accounts (or handles 403 for orgs without Open Banking)" do
    begin
      response = client.aisp.accounts(ORGANISATION_ID)
      expect(response.data).to be_an(Array)
    rescue Felloh::ForbiddenError
      # Expected for organisations without Open Banking
    end
  end

  it "fetches statistics (or handles 403)" do
    begin
      response = client.aisp.statistics(ORGANISATION_ID)
      expect(response.data).to be_a(Hash)
    rescue Felloh::ForbiddenError
      # Expected
    end
  end

  it "fetches transactions (or handles 403)" do
    begin
      response = client.aisp.transactions(organisation: ORGANISATION_ID, take: 5)
      expect(response.data).to be_an(Array)
    rescue Felloh::ForbiddenError
      # Expected
    end
  end
end
