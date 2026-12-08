# frozen_string_literal: true

module Elevenlabs
  module Types
    # A variant of a service identified by its duration, with optional price override.
    class ReceptionServiceVariant < ::Elevenlabs::Internal::Types::Model
      # Stable ID of this option; keep it when editing so bookings and promotions still match.
      field :id, -> { String }, optional: true, nullable: false
      # How long this option takes, in minutes.
      field :duration_minutes, -> { Integer }, optional: false, nullable: false
      # Price of this option in the workspace's currency; null means no listed price.
      field :price, -> { Float }, optional: true, nullable: true
      # Whether customers can book this option.
      field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(duration_minutes, 'duration_minutes', max: 43_200)
        Validator.validate_number!(price, 'price', min: 0)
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
