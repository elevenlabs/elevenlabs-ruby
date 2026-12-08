# frozen_string_literal: true

module Elevenlabs
  module Types
    class LlmSchemaOverride < ::Elevenlabs::Internal::Types::Model
      field :source, -> { ::Elevenlabs::Types::LlmSchemaOverrideSource }, optional: true, nullable: false
      # Prompt override for the LLM. If not provided, the original schema description is used.
      field :prompt, -> { String }, optional: true, nullable: true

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
