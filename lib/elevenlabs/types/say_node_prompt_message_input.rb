# frozen_string_literal: true

module Elevenlabs
  module Types
    class SayNodePromptMessageInput < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::SayNodePromptMessageInputType }, optional: true, nullable: false
      # Description of the message the LLM should generate. It is appended to the agent's system prompt while this node is active.
      field :prompt, -> { String }, optional: false, nullable: false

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
