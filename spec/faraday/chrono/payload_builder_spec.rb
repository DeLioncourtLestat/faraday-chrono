# frozen_string_literal: true

RSpec.describe Faraday::Chrono::PayloadBuilder do
  let(:filter)  { instance_double(Faraday::Chrono::Filter) }
  let(:options) { { key: "test", log_request_body: false, log_response_body: false, headers: :all } }
  let(:builder) { described_class.new(filter: filter, options: options) }

  describe "#build" do
    # includes key, method, path, status, duration
    # filters url via filter.filter_url
    # filters request headers via filter.filter_headers
    # omits request body when log_request_body: false
    # includes request body when log_request_body: true
    # omits response body when log_response_body: false
    # includes response body when log_response_body: true
    # omits all headers when headers: :none
    # includes only specified headers when headers: [:content-type]
  end

  describe "#build_error" do
    # includes error object
    # status is nil
    # duration is present
  end
end
