# frozen_string_literal: true

module Elevenlabs
  module Agents
    module LlmUsage
      module Types
        class LlmUsageCalculatorPublicRequestModel < ::Elevenlabs::Internal::Types::Model
          # Length of the prompt in characters.
          field :prompt_length, -> { Integer }, optional: false, nullable: false
          # Pages of content in PDF documents or URLs in the agent's knowledge base.
          field :number_of_pages, -> { Integer }, optional: false, nullable: false
          # Whether RAG is enabled.
          field :rag_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
          # Service tier to price against. Only affects models that offer the tier; others fall back to their standard price.
          field :service_tier, -> { ::Elevenlabs::Types::LlmServiceTier }, optional: true, nullable: false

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
  end
end
