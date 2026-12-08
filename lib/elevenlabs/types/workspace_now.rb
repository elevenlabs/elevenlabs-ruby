# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkspaceNow < ::Elevenlabs::Internal::Types::Model
      # Represents a calendar date as individual numeric components.
      field :today, -> { ::Elevenlabs::Types::DateModel }, optional: false, nullable: false
      # Current hour (0-23)
      field :hour, -> { Integer }, optional: false, nullable: false
      # Current minute (0-59)
      field :minute, -> { Integer }, optional: false, nullable: false
      # Unix timestamp in milliseconds when this was generated
      field :fetched_at_ms, -> { Integer }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(hour, 'hour', min: 0)
        ::Elevenlabs::Validator.validate_integer!(minute, 'minute', min: 0)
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
