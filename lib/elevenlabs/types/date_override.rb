# frozen_string_literal: true

module Elevenlabs
  module Types
    class DateOverride < ::Elevenlabs::Internal::Types::Model
      # First local date the override applies on.
      field :start_date, -> { String }, optional: false, nullable: false
      # Last local date the override applies on, inclusive.
      field :end_date, -> { String }, optional: false, nullable: false
      # Calling windows on every day from `start_date` to `end_date`, replacing the weekly ones. Empty means no calls on those days.
      field :intervals, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CallingIntervalPolicy] }, optional: true, nullable: false
      # What the override is for, such as `Christmas`.
      field :name, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1, max_length: 100)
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
