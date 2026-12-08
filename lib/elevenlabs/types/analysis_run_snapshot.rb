# frozen_string_literal: true

module Elevenlabs
  module Types
    # LLM cost of the most recent post-call analysis pass on this conversation.
    class AnalysisRunSnapshot < ::Elevenlabs::Internal::Types::Model
      field :price, -> { Float }, optional: true, nullable: false
      field :charge, -> { Integer }, optional: true, nullable: false
      field :price_per_feature, -> { ::Elevenlabs::Internal::Types::Hash[String, Float] }, optional: true, nullable: false
      field :charge_per_feature, -> { ::Elevenlabs::Internal::Types::Hash[String, Integer] }, optional: true, nullable: false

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
