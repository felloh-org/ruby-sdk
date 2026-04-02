# frozen_string_literal: true

require "securerandom"
require_relative "../support/integration_helper"

RSpec.describe "Error handling", :integration do
  let(:client) { create_client }

  it "raises NotFoundError for a non-existent booking" do
    expect { client.bookings.get("00000000-0000-0000-0000-000000000000") }
      .to raise_error(Felloh::NotFoundError) { |err|
        expect(err.status_code).to eq(404)
        expect(err.meta).to be_a(Hash)
      }
  end
end
