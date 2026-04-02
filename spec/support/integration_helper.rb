# frozen_string_literal: true

require "webmock/rspec"
WebMock.allow_net_connect!

require "dotenv"
Dotenv.load(File.expand_path("../../../.env", __FILE__))

# Also try loading from node-sdk .env for shared credentials
node_env = File.expand_path("../../../../node-sdk/.env", __FILE__)
Dotenv.load(node_env) if File.exist?(node_env)

SANDBOX_BASE_URL = "https://sandbox.felloh.com"

def required_env(name)
  value = ENV[name]
  raise "Missing required environment variable: #{name}. " \
        "Set it in a .env file or export it before running integration tests." unless value && !value.empty?
  value
end

PUBLIC_KEY = required_env("FELLOH_PUBLIC_KEY")
PRIVATE_KEY = required_env("FELLOH_PRIVATE_KEY")
ORGANISATION_ID = required_env("FELLOH_ORGANISATION_ID")

def create_client
  Felloh::Client.new(
    public_key: PUBLIC_KEY,
    private_key: PRIVATE_KEY,
    base_url: SANDBOX_BASE_URL,
    logger: ->(entry) {
      status = entry[:status_code] || "ERR"
      puts "  [felloh] #{entry[:method]} #{entry[:url]} -> #{status} (#{entry[:duration_ms]}ms)"
    }
  )
end

def test_ref(prefix = "SDK-TEST")
  "#{prefix}-#{Time.now.to_i}-#{SecureRandom.hex(4)}"
end
