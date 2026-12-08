# frozen_string_literal: true

module Elevenlabs
  module Types
    class RegionalProcessingSurchargeInfo < ::Elevenlabs::Internal::Types::Model
      # The surcharge multiplier applied to this model's pricing (e.g. 1.1 for a 10% surcharge).
      field :multiplier, -> { Float }, optional: false, nullable: false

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
