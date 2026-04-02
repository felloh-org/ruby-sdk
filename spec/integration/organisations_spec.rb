# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Organisations", :integration do
  let(:client) { create_client }

  it "lists organisations including the test one" do
    response = client.organisations.list
    expect(response.data).to be_an(Array)
    expect(response.data.length).to be >= 1
  end
end
