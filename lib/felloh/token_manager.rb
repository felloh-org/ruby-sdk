# frozen_string_literal: true

require "net/http"
require "json"
require "uri"

module Felloh
  class TokenManager
    def initialize(config)
      @public_key = config[:public_key]
      @private_key = config[:private_key]
      @base_url = config[:base_url] || "https://api.felloh.com"
      @refresh_buffer = config[:token_refresh_buffer] || 60
      @token = nil
      @expires_at = 0
      @mutex = Mutex.new
    end

    def get_token
      now = Time.now.to_i
      return @token if @token && now < @expires_at - @refresh_buffer

      refresh!
      @token
    end

    def force_refresh!
      @mutex.synchronize do
        @token = nil
        @expires_at = 0
      end
      refresh!
    end

    private

    def refresh!
      @mutex.synchronize do
        # Double-check after acquiring lock
        now = Time.now.to_i
        return if @token && now < @expires_at - @refresh_buffer

        do_refresh!
      end
    end

    def do_refresh!
      uri = URI("#{@base_url}/token")
      http = Net::HTTP.new(uri.host, uri.port)
      http.use_ssl = uri.scheme == "https"

      request = Net::HTTP::Post.new(uri.path)
      request["Content-Type"] = "application/json"
      request.body = JSON.generate(
        public_key: @public_key,
        private_key: @private_key
      )

      response = begin
        http.request(request)
      rescue StandardError => e
        raise NetworkError.new("Failed to connect to Felloh API for token refresh", cause: e)
      end

      body = JSON.parse(response.body)

      unless response.is_a?(Net::HTTPSuccess)
        errors = body["errors"].is_a?(Array) ? body["errors"] : []
        message = errors.dig(0, "message") || body.dig("meta", "message") || "Authentication failed"
        raise AuthenticationError.new(message, errors: errors, meta: body["meta"] || {})
      end

      @token = body.dig("data", "token")
      @expires_at = body.dig("data", "expiry_time")
    end
  end
end
