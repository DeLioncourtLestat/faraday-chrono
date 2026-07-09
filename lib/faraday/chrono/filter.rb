# frozen_string_literal: true

module Faraday
  module Chrono
    # Applies credential and custom filtering to headers, URLs, and bodies
    # before they reach any logger. All filtering decisions are centralised
    # here so no raw sensitive data escapes into log output.
    class Filter
      # Header names that are always treated as credentials when
      # filter_credentials is enabled. Matched case-insensitively.
      CREDENTIAL_HEADERS = %w[
        authorization
        api-key
        x-api-key
        x-auth-token
        x-access-token
        x-secret-key
        proxy-authorization
      ].freeze

      # Query-param names that are always treated as credentials when
      # filter_credentials is enabled. Matched case-insensitively.
      CREDENTIAL_PARAMS = %w[
        access_token
        api_key
        api_secret
        client_secret
        refresh_token
        token
        secret
        password
      ].freeze

      REDACTED = "[FILTERED]"

      # @param filter_credentials [Boolean] from global Configuration
      # @param filtered_headers   [Array<String>] extra header names to redact
      # @param filtered_params    [Array<String>] extra param names to redact
      def initialize(filter_credentials:, filtered_headers: [], filtered_params: [])
        # Normalise header and param name lists to lowercase for case-insensitive comparison
      end

      # Returns a copy of headers with sensitive values replaced by REDACTED.
      # Headers are a hash-like object (Faraday::Utils::Headers or plain Hash).
      def filter_headers(headers)
        # Iterate over headers; call sensitive_header? for each key
        # Replace value with REDACTED if matched; leave others unchanged
      end

      # Returns the URL string with sensitive query-param values replaced by REDACTED.
      # Parses query string, redacts matched params, then reconstructs the URL.
      def filter_url(url)
        # Parse the URI; iterate query params; call sensitive_param? for each key
        # Replace value with REDACTED if matched; rebuild URI
      end

      private

      # Returns true if this header name should be redacted.
      def sensitive_header?(name)
        # Check downcased name against CREDENTIAL_HEADERS (if filter_credentials)
        # and against the custom filtered_headers list
      end

      # Returns true if this query param name should be redacted.
      def sensitive_param?(name)
        # Check downcased name against CREDENTIAL_PARAMS (if filter_credentials)
        # and against the custom filtered_params list
      end
    end
  end
end
