# frozen_string_literal: true

module Elevenlabs
  module Types
    # The agent's data collection items that steer follow-up calls. Each defaults
    # to the built-in item for its purpose; `null` turns it off.
    class DataCollectionConfig < ::Elevenlabs::Internal::Types::Model
      # The item holding when the contact asked to be called back.
      field :callback_time, -> { String }, optional: true, nullable: true
      # The item holding another number the contact asked to be called on.
      field :redirect_phone_number, -> { String }, optional: true, nullable: true
      # The item that is true when the contact asked not to be called again.
      field :stop, -> { String }, optional: true, nullable: true
      # Copies data collection results into dynamic variables for later calls: each key is a data collection item ID and its value the variable's name.
      field :mappings, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(callback_time, 'callback_time', min_length: 1)
        ::Elevenlabs::Validator.validate_string!(redirect_phone_number, 'redirect_phone_number', min_length: 1)
        ::Elevenlabs::Validator.validate_string!(stop, 'stop', min_length: 1)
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
