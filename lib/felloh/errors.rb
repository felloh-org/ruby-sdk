# frozen_string_literal: true

module Felloh
  # Base error class for all Felloh API errors.
  class Error < StandardError
    attr_reader :status_code, :errors, :meta

    def initialize(message, status_code:, errors: [], meta: {})
      @status_code = status_code
      @errors = errors
      @meta = meta
      super(message)
    end

    # Build the appropriate error subclass from an HTTP response.
    def self.from_response(status_code, body)
      errors = body.is_a?(Hash) && body["errors"].is_a?(Array) ? body["errors"] : []
      meta = body.is_a?(Hash) && body["meta"].is_a?(Hash) ? body["meta"] : {}
      message = errors.dig(0, "message") || meta["message"] || "Request failed with status #{status_code}"

      case status_code
      when 401 then AuthenticationError.new(message, errors: errors, meta: meta)
      when 403 then ForbiddenError.new(message, errors: errors, meta: meta)
      when 404 then NotFoundError.new(message, errors: errors, meta: meta)
      when 422 then ValidationError.new(message, errors: errors, meta: meta)
      when 429 then RateLimitError.new(message, errors: errors, meta: meta)
      when 500..599 then ServerError.new(message, status_code: status_code, errors: errors, meta: meta)
      else new(message, status_code: status_code, errors: errors, meta: meta)
      end
    end
  end

  # Thrown when API credentials are invalid or the JWT token has expired (HTTP 401).
  class AuthenticationError < Error
    def initialize(message, errors: [], meta: {})
      super(message, status_code: 401, errors: errors, meta: meta)
    end
  end

  # Thrown when the authenticated user lacks permission (HTTP 403).
  class ForbiddenError < Error
    def initialize(message, errors: [], meta: {})
      super(message, status_code: 403, errors: errors, meta: meta)
    end
  end

  # Thrown when the requested resource does not exist (HTTP 404).
  class NotFoundError < Error
    def initialize(message, errors: [], meta: {})
      super(message, status_code: 404, errors: errors, meta: meta)
    end
  end

  # Thrown when the request body fails validation (HTTP 422).
  class ValidationError < Error
    def initialize(message, errors: [], meta: {})
      super(message, status_code: 422, errors: errors, meta: meta)
    end
  end

  # Thrown when the API rate limit has been exceeded (HTTP 429).
  class RateLimitError < Error
    def initialize(message, errors: [], meta: {})
      super(message, status_code: 429, errors: errors, meta: meta)
    end
  end

  # Thrown on Felloh server errors (HTTP 5xx). The SDK automatically retries these.
  class ServerError < Error
    def initialize(message, status_code: 500, errors: [], meta: {})
      super(message, status_code: status_code, errors: errors, meta: meta)
    end
  end

  # Thrown when the HTTP request fails at the network level.
  class NetworkError < Error
    attr_reader :cause_error

    def initialize(message, cause: nil)
      @cause_error = cause
      super(message, status_code: 0)
    end
  end

  # Thrown when webhook signature verification fails.
  class WebhookSignatureError < StandardError; end
end
