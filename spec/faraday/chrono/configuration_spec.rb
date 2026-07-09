# frozen_string_literal: true

RSpec.describe Faraday::Chrono::Configuration do
  subject(:config) { described_class.new }

  describe "defaults" do
    # filter_credentials is true by default
    # filtered_headers and filtered_params are empty arrays by default
  end

  describe "#add_logger / #logger" do
    # registers a named logger proc and retrieves it by name
    # raises or returns nil for unknown logger names
  end

  describe "#loggers" do
    # returns all registered loggers as a hash
  end
end
