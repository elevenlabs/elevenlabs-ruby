# frozen_string_literal: true

module Elevenlabs
  module Types
    class RetryPolicy < ::Elevenlabs::Internal::Types::Model
      # How long to wait before a short retry.
      field :retry_delay_seconds, -> { Integer }, optional: true, nullable: false
      # Retries a calling window allows after a failed call. Once used up, the next retry waits for the following window, which starts afresh.
      field :max_short_retries, -> { Integer }, optional: true, nullable: false
      # The most calls a lead gets, counting the first.
      field :max_total_calls, -> { Integer }, optional: true, nullable: false
      # The most callbacks to honor for one number.
      field :max_callbacks, -> { Integer }, optional: true, nullable: false
      # The most times a lead follows a request to call another number.
      field :max_redirects, -> { Integer }, optional: true, nullable: false
      field :interval_placement, -> { ::Elevenlabs::Types::IntervalPlacement }, optional: true, nullable: false
      # How far `rotate` placement moves each call. Only used by `rotate`.
      field :rotate_step_seconds, -> { Integer }, optional: true, nullable: false
      # Calls to one number that may fail in a row before the lead moves on to its next listed number, or ends when there is none. An answered call, or a redirect to a new number, restarts the count. Unset leaves only `max_total_calls`.
      field :max_consecutive_failures_per_number, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(max_short_retries, 'max_short_retries', min: 0, max: 30)
        ::Elevenlabs::Validator.validate_integer!(max_total_calls, 'max_total_calls', min: 1, max: 30)
        ::Elevenlabs::Validator.validate_integer!(max_callbacks, 'max_callbacks', min: 0, max: 30)
        ::Elevenlabs::Validator.validate_integer!(max_redirects, 'max_redirects', min: 0, max: 30)
        ::Elevenlabs::Validator.validate_integer!(max_consecutive_failures_per_number, 'max_consecutive_failures_per_number', min: 1, max: 30)
      end

      def self.load(str)
        coerce(::JSON.parse(str, symbolize_names: true))
      end

      def self.dump(value)
        coerced = coerce(value)
        ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
      end
    end
  end
end
