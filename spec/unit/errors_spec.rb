# frozen_string_literal: true

RSpec.describe Felloh::Error do
  describe ".from_response" do
    it "returns AuthenticationError for 401" do
      err = Felloh::Error.from_response(401, { "errors" => [{ "message" => "Bad creds" }], "meta" => {} })
      expect(err).to be_a(Felloh::AuthenticationError)
      expect(err.status_code).to eq(401)
      expect(err.message).to eq("Bad creds")
    end

    it "returns ForbiddenError for 403" do
      err = Felloh::Error.from_response(403, { "errors" => [], "meta" => { "message" => "Forbidden" } })
      expect(err).to be_a(Felloh::ForbiddenError)
      expect(err.status_code).to eq(403)
    end

    it "returns NotFoundError for 404" do
      err = Felloh::Error.from_response(404, { "errors" => [], "meta" => { "message" => "Not found" } })
      expect(err).to be_a(Felloh::NotFoundError)
      expect(err.status_code).to eq(404)
    end

    it "returns ValidationError for 422" do
      err = Felloh::Error.from_response(422, { "errors" => [{ "message" => "Invalid" }], "meta" => {} })
      expect(err).to be_a(Felloh::ValidationError)
      expect(err.status_code).to eq(422)
    end

    it "returns RateLimitError for 429" do
      err = Felloh::Error.from_response(429, { "errors" => [], "meta" => { "message" => "Too many" } })
      expect(err).to be_a(Felloh::RateLimitError)
      expect(err.status_code).to eq(429)
    end

    it "returns ServerError for 5xx" do
      err = Felloh::Error.from_response(502, { "errors" => [], "meta" => { "message" => "Bad gateway" } })
      expect(err).to be_a(Felloh::ServerError)
      expect(err.status_code).to eq(502)
    end

    it "returns base Error for unknown status codes" do
      err = Felloh::Error.from_response(418, { "errors" => [], "meta" => {} })
      expect(err).to be_a(Felloh::Error)
      expect(err).not_to be_a(Felloh::ServerError)
      expect(err.status_code).to eq(418)
    end

    it "falls back to generic message when no errors or meta" do
      err = Felloh::Error.from_response(400, {})
      expect(err.message).to eq("Request failed with status 400")
    end
  end

  describe Felloh::NetworkError do
    it "stores the cause" do
      cause = StandardError.new("connection refused")
      err = Felloh::NetworkError.new("Network failed", cause: cause)
      expect(err.status_code).to eq(0)
      expect(err.cause_error).to eq(cause)
    end
  end

  describe Felloh::WebhookSignatureError do
    it "is a StandardError" do
      err = Felloh::WebhookSignatureError.new("bad sig")
      expect(err).to be_a(StandardError)
      expect(err.message).to eq("bad sig")
    end
  end
end
