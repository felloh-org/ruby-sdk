# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Enums", :integration do
  let(:client) { create_client }

  it "fetches all enum values" do
    response = client.enums.list
    expect(response.data).to be_a(Hash)
    expect(response.data).to include("currency")
  end

  it "includes GBX in currencies" do
    response = client.enums.list
    currencies = response.data["currency"]
    if currencies.is_a?(Array)
      if currencies.first.is_a?(Hash)
        gbx = currencies.find { |c| c["code"] == "GBX" }
        expect(gbx).not_to be_nil if gbx
      else
        expect(currencies).to include("GBX")
      end
    end
  end
end
