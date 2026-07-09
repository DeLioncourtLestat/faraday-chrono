# frozen_string_literal: true

module Faraday
  module Chrono
    # Converts a payload hash into a human-readable log message string.
    # Supports two modes controlled by the trace: option.
    #
    # Trace mode (single line):
    #   [sf-123] POST /users 201 142ms
    #
    # Normal mode (multi-line):
    #   [sf-123] --> POST https://api.example.com/users
    #   [sf-123]     Authorization: [FILTERED]
    #   [sf-123]     Content-Type: application/json
    #   [sf-123]     Body: {"name":"Alice"}
    #   [sf-123] <-- 201 in 142ms
    #   [sf-123]     Content-Type: application/json
    #   [sf-123]     Body: {"id":1}
    #
    # Error (both modes append the error):
    #   [sf-123] POST /users ERROR ConnectionFailed in 12ms
    class Formatter
      # @param trace [Boolean] enable single-line trace mode
      # @param key   [String, nil] prefix string; omitted from output when nil
      def initialize(trace: false, key: nil)
        # Store trace and key
      end

      # Format a successful request/response payload into a log string.
      # @param payload [Hash] as produced by PayloadBuilder#build
      # @return [String]
      def format(payload)
        # Delegate to trace_line or normal_lines depending on @trace
        # Join multi-line results with newline
      end

      # Format a failed request payload into a log string.
      # @param payload [Hash] as produced by PayloadBuilder#build_error
      # @return [String]
      def format_error(payload)
        # Single line in both modes: [key] METHOD path ERROR ClassName in DURATIONms
      end

      private

      def trace_line(payload)
        # "#{prefix}#{method} #{path} #{status} #{duration_str}"
      end

      def normal_lines(payload)
        # Build array of lines:
        #   request line, optional request headers lines, optional request body line
        #   response line, optional response headers lines, optional response body line
        # Return joined string
      end

      def prefix
        # "[#{@key}] " when key present, "" otherwise
      end

      def duration_str(ms)
        # "142ms" for < 1000ms, "1.24s" for >= 1000ms
      end

      def format_headers(headers)
        # Returns array of "    HeaderName: value" lines
      end
    end
  end
end
