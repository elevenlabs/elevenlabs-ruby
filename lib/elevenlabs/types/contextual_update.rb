# frozen_string_literal: true

module Elevenlabs
  module Types
    class ContextualUpdate < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::ContextualUpdateType }, optional: true, nullable: false
      # Context text to inject into the conversation without interrupting.
      field :text, -> { String }, optional: false, nullable: false
      # Optional client-supplied identifier. When a newer update with the same context_id arrives, the older one supersedes it: the older update is dropped from the LLM view and visually marked as superseded in the rendered transcript.
      field :context_id, -> { String }, optional: true, nullable: false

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
