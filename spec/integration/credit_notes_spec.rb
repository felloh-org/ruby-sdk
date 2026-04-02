# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Credit Notes", :integration do
  let(:client) { create_client }

  it "lists credit notes" do
    response = client.credit_notes.list(organisation: ORGANISATION_ID, take: 5)
    expect(response.data).to be_an(Array)
  end

  it "fetches a credit note if any exist" do
    listed = client.credit_notes.list(organisation: ORGANISATION_ID, take: 1)
    if listed.data.length > 0
      note = client.credit_notes.get(listed.data[0]["id"])
      expect(note.data["id"]).to eq(listed.data[0]["id"])
    end
  end
end
