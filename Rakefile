# frozen_string_literal: true

require "rspec/core/rake_task"

RSpec::Core::RakeTask.new(:spec) do |t|
  t.rspec_opts = "--tag ~integration"
end

RSpec::Core::RakeTask.new("spec:integration") do |t|
  t.rspec_opts = "--tag integration"
end

RSpec::Core::RakeTask.new("spec:all")

task default: :spec
