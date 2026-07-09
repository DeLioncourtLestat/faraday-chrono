# frozen_string_literal: true

RSpec.describe Faraday::Chrono::Middleware do
  # Build a minimal Faraday connection with the middleware under test.
  # Use Faraday::Adapter::Test to stub HTTP responses without real network calls.

  let(:stubs) { Faraday::Adapter::Test::Stubs.new }
  let(:options) { {} }
  let(:escape_hatch) { nil }

  let(:conn) do
    Faraday.new do |f|
      if escape_hatch
        f.use :chrono, options, &escape_hatch
      else
        f.use :chrono, options
      end
      f.adapter :test, stubs
    end
  end

  before { stubs.get("/ping") { [200, {}, "pong"] } }
  before { FaradayChrono.reset! }
  after  { FaradayChrono.reset! }

  describe "default_logger" do
    # logs to Rails.logger.info when Rails is defined
    # logs to $stdout when Rails is not defined
    # does not log when default_logger: false
  end

  describe "trace mode" do
    let(:options) { { trace: true, key: "t1" } }

    # log output is a single line matching "[t1] GET /ping 200 \d+ms"
  end

  describe "key prefix" do
    let(:options) { { key: "sf-123" } }

    # every log line starts with "[sf-123]"
  end

  describe "named loggers" do
    let(:spy) { [] }

    before do
      FaradayChrono.configure { |c| c.add_logger(:spy) { |payload, msg| spy << msg } }
    end

    # spy logger receives message when loggers: { spy: true }
    # spy logger is not called when loggers: { spy: false }
    # spy logger is not called when not listed in loggers: option
  end

  describe "escape hatch block" do
    let(:captured) { [] }
    let(:escape_hatch) { ->(payload, message) { captured << [payload, message] } }

    # block is called with payload hash and formatted message string
    # payload has filtering already applied (no raw credentials)
  end

  describe "credential filtering" do
    # Authorization header value is [FILTERED] in log output
    # access_token query param is [FILTERED] in log output
  end

  describe "headers: :none" do
    let(:options) { { headers: :none } }

    # no header lines appear in log output
  end

  describe "headers: [array]" do
    let(:options) { { headers: ["content-type"] } }

    # only content-type header appears; others are excluded
  end

  describe "error logging" do
    # logs error class name and duration when connection fails
    # re-raises the original exception after logging
  end
end
