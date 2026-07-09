# frozen_string_literal: true

module Faraday
  module Chrono
    # Assembles the structured payload hash that is passed to every log target
    # (default logger, named loggers, and the escape-hatch block).
    # All filtering is applied here so every consumer receives clean data.
    #
    # Payload shape:
    # {
    #   key:      "sf-123",          # nil when no key configured
    #   method:   :post,
    #   url:      "https://...",     # filtered query params
    #   path:     "/users",
    #   status:   201,               # nil for connection errors
    #   duration: 142.3,             # milliseconds as Float
    #   error:    nil,               # exception object on connection failure
    #   request: {
    #     headers: { ... },          # filtered; nil when headers logging disabled
    #     body:    "..."             # nil when log_request_body: false
    #   },
    #   response: {
    #     headers: { ... },          # filtered; nil when headers logging disabled
    #     body:    "..."             # nil when log_response_body: false
    #   }
    # }
    class PayloadBuilder
      # @param filter  [Filter]  pre-configured Filter instance
      # @param options [Hash]    middleware options (key, log_request_body, log_response_body, headers)
      def initialize(filter:, options:)
        # Store filter and relevant options
      end

      # Build the payload hash from a completed request/response cycle.
      # @param request_data [Hash]           captured before the network call
      # @param response_env [Faraday::Env]   env after on_complete
      # @param duration     [Float]          elapsed milliseconds
      def build(request_data:, response_env:, duration:)
        # Delegate to build_request and build_response helpers
        # Apply filter.filter_url to url
        # Merge key, method, status, duration
      end

      # Build the payload hash for a connection error (no response).
      # @param request_data [Hash]      captured before the network call
      # @param error        [Exception] the raised error
      # @param duration     [Float]     elapsed milliseconds
      def build_error(request_data:, error:, duration:)
        # Same as build but status is nil, error contains the exception
      end

      private

      def build_request(request_data)
        # Extract method, url, and conditionally headers/body based on options
        # Apply filter.filter_headers to request headers
      end

      def build_response(env)
        # Extract status and conditionally headers/body based on options
        # Apply filter.filter_headers to response headers
      end

      def include_headers?
        # Check options[:headers] setting (:all, :none, or an array of names)
        # :all and array → true; :none → false
      end

      def select_headers(headers)
        # When options[:headers] is an array, return only those named headers
        # Otherwise return full filtered header hash
      end
    end
  end
end
