# frozen_string_literal: true

require_relative "lib/felloh/version"

Gem::Specification.new do |spec|
  spec.name = "felloh"
  spec.version = Felloh::VERSION
  spec.authors = ["Felloh"]
  spec.email = ["support@felloh.com"]

  spec.summary = "Official Ruby SDK for the Felloh payments API"
  spec.description = "Ruby client for the Felloh payment platform. Manage bookings, transactions, payment links, refunds, and more."
  spec.homepage = "https://github.com/felloh-org/ruby-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/felloh-org/ruby-sdk"
  spec.metadata["changelog_uri"] = "https://github.com/felloh-org/ruby-sdk/blob/main/CHANGELOG.md"
  spec.metadata["documentation_uri"] = "https://developers.felloh.com"
  spec.metadata["github_repo"] = "https://github.com/felloh-org/ruby-sdk"
  spec.metadata["allowed_push_host"] = "https://rubygems.pkg.github.com/felloh-org"

  spec.files = Dir["lib/**/*.rb", "LICENSE", "README.md", "CHANGELOG.md"]
  spec.require_paths = ["lib"]

  # No external runtime dependencies — uses only stdlib (net/http, json, openssl)
end
