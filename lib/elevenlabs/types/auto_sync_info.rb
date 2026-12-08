# frozen_string_literal: true

module Elevenlabs
  module Types
    class AutoSyncInfo < ::Elevenlabs::Internal::Types::Model
      # Minimum frequency (in days) at which the document is refreshed. The actual interval may be shorter, never longer.
      field :minimum_frequency_days, -> { Integer }, optional: true, nullable: false
      # Whether to remove the document if the URL becomes unavailable
      field :auto_remove, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Number of consecutive sync failures
      field :consec_failures, -> { Integer }, optional: true, nullable: false
      # Unix timestamp for the next scheduled sync or None (in case of folders)
      field :next_refresh_by, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(minimum_frequency_days, 'minimum_frequency_days', min: 1, max: 180)
        ::Elevenlabs::Validator.validate_integer!(consec_failures, 'consec_failures', min: 0)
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
