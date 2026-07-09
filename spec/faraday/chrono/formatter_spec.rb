# frozen_string_literal: true

RSpec.describe Faraday::Chrono::Formatter do
  let(:payload) do
    {
      key: "sf-123",
      method: :post,
      url: "https://api.example.com/users",
      path: "/users",
      status: 201,
      duration: 142.3,
      error: nil,
      request: { headers: { "Content-Type" => "application/json" }, body: nil },
      response: { headers: { "Content-Type" => "application/json" }, body: nil }
    }
  end

  describe "#format in trace mode" do
    subject(:formatter) { described_class.new(trace: true, key: "sf-123") }

    # produces a single line: "[sf-123] POST /users 201 142ms"
    # omits key prefix when key is nil
    # formats duration as seconds for requests >= 1000ms
  end

  describe "#format in normal mode" do
    subject(:formatter) { described_class.new(trace: false, key: "sf-123") }

    # produces request line with method and full url
    # includes request headers when present in payload
    # includes response status and duration
    # includes response headers when present in payload
    # includes body lines when body is present in payload
  end

  describe "#format_error" do
    # single line containing method, path, error class name, duration
    # works in both trace and normal modes
  end
end
