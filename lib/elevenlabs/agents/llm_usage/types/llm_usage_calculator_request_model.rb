# frozen_string_literal: true

module Elevenlabs
  module Agents
    module LlmUsage
      module Types
        class LlmUsageCalculatorRequestModel < ::Elevenlabs::Internal::Types::Model
          field :agent_id, -> { String }, optional: false, nullable: false
          # Length of the prompt in characters.
          field :prompt_length, -> { Integer }, optional: true, nullable: true
          # Pages of content in pdf documents OR urls in agent's Knowledge Base.
          field :number_of_pages, -> { Integer }, optional: true, nullable: true
          # Whether RAG is enabled.
          field :rag_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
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
