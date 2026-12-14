# frozen_string_literal: true

module Elevenlabs
  module Types
    # An allowance; each of its channels draws one unit per minute or message.
    class ChannelPool < ::Elevenlabs::Internal::Types::Model
      field :channels, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::UsageChannel] }, optional: false, nullable: false
      # Minutes for voice pools, messages for chat.
      field :included_units, -> { Float }, optional: false, nullable: false
      # Shown per minute or message past the allowance; never billed by us. Null for a hard cap.
      field :overage_price_per_unit_usd, -> { Float }, optional: true, nullable: true

      def validate!
        Validator.validate_number!(included_units, 'included_units', min: 0)
        Validator.validate_number!(overage_price_per_unit_usd, 'overage_price_per_unit_usd', min: 0)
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
