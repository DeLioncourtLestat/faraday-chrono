# frozen_string_literal: true

module Faraday
  module Chrono
    # Faraday middleware registered as :chrono.
    # Intercepts every request/response cycle, builds a filtered payload,
    # formats a log message, and dispatches both to all configured log targets.
    #
    # Options (passed to f.use :chrono, ...):
    #   trace:             Boolean  – one-line trace mode. Default: false.
    #   tag:               String   – prefix prepended to every log line. Default: nil.
    #   loggers:           Hash     – { logger_name => Boolean } opt named loggers in/out.
    #                                 Named loggers must be registered in global config first.
    #   default_logger:    Boolean  – write to Rails.logger (or $stdout). Default: true.
    #   headers:           Symbol|Array – :all (default), :none, or [header_name, ...]
    #   log_request_body:  Boolean  – include request body. Default: false.
    #   log_response_body: Boolean  – include response body. Default: false.
    #
    # Block (escape hatch):
    #   f.use :chrono do |payload, message|
    #     Sentry.add_breadcrumb(payload)
    #   end
    class Middleware < Faraday::Middleware
      # @param app     [#call]  next middleware in the stack
      # @param options [Hash]   per-connection options described above
      # @param block   [Proc]   optional escape-hatch block |payload, message|
      def initialize(app, options = {}, &block)
        super(app)
        @tag = options.fetch(:tag, FaradayChrono.config.tag)

        # Merge options with defaults
        # Store escape-hatch block
        # Instantiate Filter using global config + per-connection overrides
        # Instantiate PayloadBuilder with filter and options
        # Instantiate Formatter with trace and tag from options
      end

      # Rack-style entry point called for every HTTP request.
      def call(env)
        logger.info("#{prefix} #{env.method.to_s.upcase} #{env.url}")

        @app.call(env).on_complete do |response_env|
          logger.info("#{prefix} #{response_env.status}")
        end
      end

      private

      def logger = FaradayChrono.config.logger
      def prefix = @tag ? "#{@tag}:" : ""

      def on_complete(env, request_data, started_at)
        # Compute duration in milliseconds
        # Build payload via @payload_builder.build(...)
        # Format message via @formatter.format(payload)
        # Dispatch payload and message to all enabled log targets
      end

      def on_error(request_data, error, started_at)
        # Compute duration in milliseconds
        # Build error payload via @payload_builder.build_error(...)
        # Format error message via @formatter.format_error(payload)
        # Dispatch payload and message to all enabled log targets
      end

      def dispatch(payload, message)
        # Send to default logger if options[:default_logger] is true
        #   Rails.logger.info(message) when defined, else $stdout
        # Send to each named logger enabled in options[:loggers]
        #   Look up proc from FaradayChrono.config.logger(name) and call it
        # Call @escape_hatch_block.call(payload, message) if block was given
      end

      def snapshot_request(env)
        # Return a plain Hash capturing env.method, env.url, env.request_headers,
        # env.body before the response overwrites anything in env
      end

      def default_options
        # Return hash of per-connection defaults:
        #   trace: false, tag: nil, loggers: {}, default_logger: true,
        #   headers: :all, log_request_body: false, log_response_body: false
      end
    end
  end
end
