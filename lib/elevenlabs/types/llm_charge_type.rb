# frozen_string_literal: true

module Elevenlabs
  module Types
    module LlmChargeType
      extend ::Elevenlabs::Internal::Types::Enum

      LLM_INPUT_TOKENS = :llm_input_tokens
      LLM_OUTPUT_TOKENS = :llm_output_tokens
      LLM_INPUT_CACHE_READ_TOKENS = :llm_input_cache_read_tokens
      LLM_INPUT_CACHE_WRITE_TOKENS = :llm_input_cache_write_tokens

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
