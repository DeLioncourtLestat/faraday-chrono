# frozen_string_literal: true

require "faraday"
require_relative "chrono/version"
require_relative "chrono/configuration"
require_relative "chrono/filter"
require_relative "chrono/payload_builder"
require_relative "chrono/formatter"
require_relative "chrono/middleware"

module Faraday
  module Chrono
    class Error < StandardError; end

    class << self
      # Returns the global Configuration instance (created on first access).
      def config
        @config ||= Configuration.new
      end

      # Yields the global Configuration instance for setup in an initializer.
      # Example:
      #   FaradayChrono.configure do |c|
      #     c.filter_credentials = true
      #     c.add_logger(:datadog) { |payload, msg| Datadog.logger.info(msg) }
      #   end
      def configure
        yield(config)
      end

      # Reset global config to defaults (useful in tests).
      def reset!
        @config = Configuration.new
      end
    end
  end
end

# Convenience alias so users can write FaradayChrono.configure instead of
# Faraday::Chrono.configure.
FaradayChrono = Faraday::Chrono

# Register :chrono with Faraday's middleware lookup so connections can use
#   f.use :chrono, key: "sf-123"
# without requiring the full class name.
Faraday::Middleware.register_middleware(chrono: -> { Faraday::Chrono::Middleware })
