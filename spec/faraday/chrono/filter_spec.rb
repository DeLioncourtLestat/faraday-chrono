# frozen_string_literal: true

RSpec.describe Faraday::Chrono::Filter do
  let(:filter) { described_class.new(filter_credentials: true) }

  describe "#filter_headers" do
    # redacts Authorization header value
    # redacts API-Key header value (case-insensitive match)
    # leaves non-sensitive headers unchanged
    # redacts custom filtered_headers when provided
    # does not redact anything when filter_credentials: false and no custom list
  end

  describe "#filter_url" do
    # redacts access_token query param value
    # leaves non-sensitive params unchanged
    # redacts custom filtered_params when provided
    # returns url unchanged when no sensitive params present
    # handles urls with no query string
  end
end
