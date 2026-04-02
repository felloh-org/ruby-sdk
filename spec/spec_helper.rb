# frozen_string_literal: true

require "webmock/rspec"
require "felloh"

# Disable real connections by default; integration tests re-enable them.
WebMock.disable_net_connect!

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.filter_run_when_matching :focus
  config.order = :random
  Kernel.srand config.seed
end

# ── Shared helpers for unit/resource tests ──────────────────────────

TOKEN_RESPONSE = {
  "data" => { "token" => "test-jwt-token", "expiry_time" => Time.now.to_i + 3600 },
  "meta" => { "code" => 200, "reason" => "OK", "message" => "Success", "request_id" => "req-1" }
}.freeze

def stub_token!
  stub_request(:post, "https://api.felloh.com/token")
    .to_return(
      status: 200,
      headers: { "Content-Type" => "application/json" },
      body: TOKEN_RESPONSE.to_json
    )
end

def make_list_response(data, count: nil)
  {
    "data" => data,
    "errors" => [],
    "meta" => {
      "code" => 200,
      "reason" => "OK",
      "message" => "Success",
      "request_id" => "req-list",
      "count" => (count || data.length).to_s
    }
  }
end

def make_single_response(data)
  {
    "data" => data,
    "errors" => [],
    "meta" => {
      "code" => 200,
      "reason" => "OK",
      "message" => "Success",
      "request_id" => "req-single"
    }
  }
end

def build_client(**overrides)
  config = { public_key: "pub", private_key: "priv" }.merge(overrides)
  Felloh::Client.new(**config)
end
