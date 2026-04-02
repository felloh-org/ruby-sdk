# frozen_string_literal: true

require "net/http"
require "json"
require "uri"

module Felloh
  # Represents the response from the Felloh API.
  class Response
    attr_reader :data, :errors, :meta

    def initialize(data:, errors: [], meta: {})
      @data = data
      @errors = errors
      @meta = meta
    end
  end

  class HttpClient
    def initialize(token_manager, config)
      @token_manager = token_manager
      @base_url = config[:base_url] || "https://api.felloh.com"
      @timeout = config[:timeout] || 30
      @max_retries = config[:max_retries] || 2
      @logger = config[:logger]
    end

    def request(method:, path:, body: nil, query: nil)
      last_error = nil
      retried_401 = false

      (0..@max_retries).each do |attempt|
        token = @token_manager.get_token
        url = build_url(path, query)
        uri = URI(url)

        http = Net::HTTP.new(uri.host, uri.port)
        http.use_ssl = uri.scheme == "https"
        http.open_timeout = @timeout
        http.read_timeout = @timeout

        req = build_request(method, uri, token, body)

        start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC)
        response = begin
          http.request(req)
        rescue StandardError => e
          duration_ms = ((Process.clock_gettime(Process::CLOCK_MONOTONIC) - start_time) * 1000).round
          log(method, url, nil, duration_ms, attempt)

          network_err = NetworkError.new("Network request failed", cause: e)
          if should_retry?(network_err, attempt)
            last_error = network_err
            backoff(attempt)
            next
          end
          raise network_err
        end

        duration_ms = ((Process.clock_gettime(Process::CLOCK_MONOTONIC) - start_time) * 1000).round
        log(method, url, response.code.to_i, duration_ms, attempt)

        if response.code.to_i == 401 && !retried_401
          retried_401 = true
          @token_manager.force_refresh!
          next
        end

        parsed = JSON.parse(response.body)

        unless response.is_a?(Net::HTTPSuccess)
          api_error = Error.from_response(response.code.to_i, parsed)
          if should_retry?(api_error, attempt)
            last_error = api_error
            backoff(attempt)
            next
          end
          raise api_error
        end

        # Normalise meta.count from string to number
        if parsed["meta"].is_a?(Hash) && parsed["meta"]["count"].is_a?(String)
          parsed["meta"]["count"] = parsed["meta"]["count"].to_i
        end

        return Response.new(
          data: parsed["data"],
          errors: parsed["errors"] || [],
          meta: parsed["meta"] || {}
        )
      end

      raise last_error || NetworkError.new("Request failed after retries")
    end

    private

    def build_url(path, query)
      url = "#{@base_url}#{path}"
      if query && !query.empty?
        params = URI.encode_www_form(query)
        url += "?#{params}"
      end
      url
    end

    def build_request(method, uri, token, body)
      request_path = uri.request_uri
      req = case method.to_s.upcase
            when "GET"    then Net::HTTP::Get.new(request_path)
            when "POST"   then Net::HTTP::Post.new(request_path)
            when "PUT"    then Net::HTTP::Put.new(request_path)
            when "DELETE" then Net::HTTP::Delete.new(request_path)
            else raise ArgumentError, "Unsupported HTTP method: #{method}"
            end

      req["Content-Type"] = "application/json"
      req["Authorization"] = "Bearer #{token}"
      req.body = JSON.generate(body) if body

      req
    end

    def should_retry?(err, attempt)
      return false if attempt >= @max_retries
      return true if err.is_a?(ServerError)
      return true if err.is_a?(NetworkError)

      false
    end

    def backoff(attempt)
      ms = [1000 * (2**attempt), 10_000].min
      sleep(ms / 1000.0)
    end

    def log(method, url, status_code, duration_ms, attempt)
      return unless @logger

      @logger.call(
        method: method,
        url: url,
        status_code: status_code,
        duration_ms: duration_ms,
        attempt: attempt
      )
    end
  end
end
