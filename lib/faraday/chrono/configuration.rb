# frozen_string_literal: true
require "logger"

module Faraday
  module Chrono
    # Holds gem-wide defaults and the named-logger registry.
    # Populated via FaradayChrono.configure { |c| ... } in an initializer.
    class Configuration
      attr_writer :logger
      attr_accessor :tag

      # When true, automatically redact well-known credential headers and query
      # params (Authorization, API-Key, access_token, etc.). Default: true.
      attr_accessor :filter_credentials

      # Extra header names (case-insensitive strings) that should always be
      # redacted in addition to the auto-detected credential headers.
      # Example: ["X-Internal-Token", "X-App-Secret"]
      attr_accessor :filtered_headers

      # Extra query-param names that should always be redacted in addition to
      # the auto-detected credential params.
      # Example: ["client_secret", "refresh_token"]
      attr_accessor :filtered_params

      def initialize
        @tag = nil
      end

      # Register a named logger that connections can opt into via loggers: { name => true }.
      # The block receives |payload, message| where both have filtering already applied.
      # Example:
      #   config.add_logger(:datadog) { |payload, msg| Datadog.logger.info(msg) }
      def add_logger(name, &block)
        # Store block under name in an internal hash
      end

      # Retrieve a named logger proc by name. Returns nil if not registered.
      def logger
        @logger ||= defined?(Rails) ? Rails.logger : Logger.new($stdout)
      end

      # All registered named loggers as { name => proc }.
      def loggers
        # Return the internal hash (frozen copy)
      end
    end
  end
end
