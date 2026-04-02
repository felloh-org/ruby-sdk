# frozen_string_literal: true

require "webmock/rspec"
WebMock.allow_net_connect!

require "dotenv"
Dotenv.load(File.expand_path("../../../.env", __FILE__))

# Also try loading from node-sdk .env for shared credentials
node_env = File.expand_path("../../../../node-sdk/.env", __FILE__)
Dotenv.load(node_env) if File.exist?(node_env)

SANDBOX_BASE_URL = "https://sandbox.felloh.com" unless defined?(SANDBOX_BASE_URL)

module IntegrationConfig
  def self.required_env(name)
    value = ENV[name]
    raise "Missing required environment variable: #{name}. " \
          "Set it in a .env file or export it before running integration tests." unless value && !value.empty?
    value
  end

  def self.public_key
    @public_key ||= required_env("FELLOH_PUBLIC_KEY")
  end

  def self.private_key
    @private_key ||= required_env("FELLOH_PRIVATE_KEY")
  end

  def self.organisation_id
    @organisation_id ||= required_env("FELLOH_ORGANISATION_ID")
  end
end

def create_client
  Felloh::Client.new(
    public_key: IntegrationConfig.public_key,
    private_key: IntegrationConfig.private_key,
    base_url: SANDBOX_BASE_URL,
    logger: ->(entry) {
      status = entry[:status_code] || "ERR"
      puts "  [felloh] #{entry[:method]} #{entry[:url]} -> #{status} (#{entry[:duration_ms]}ms)"
    }
  )
end

def organisation_id
  IntegrationConfig.organisation_id
end

def test_ref(prefix = "SDK-TEST")
  "#{prefix}-#{Time.now.to_i}-#{SecureRandom.hex(4)}"
end
