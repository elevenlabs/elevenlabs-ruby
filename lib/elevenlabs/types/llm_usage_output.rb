# frozen_string_literal: true

module Elevenlabs
  module Types
    class LlmUsageOutput < ::Elevenlabs::Internal::Types::Model
      # Token usage and USD price per LLM, keyed by model ID and broken down by token category.
      field :model_usage, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::LlmInputOutputTokensUsage] }, optional: true, nullable: false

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
