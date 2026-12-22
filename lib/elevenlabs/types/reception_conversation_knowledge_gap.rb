# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionConversationKnowledgeGap < ::Elevenlabs::Internal::Types::Model
      field :knowledge_gap_id, -> { String }, optional: false, nullable: false
      # What the caller asked that the receptionist could not answer.
      field :question, -> { String }, optional: false, nullable: false
      field :answer, -> { String }, optional: false, nullable: false
      field :status, -> { ::Elevenlabs::Types::ReceptionKnowledgeGapStatus }, optional: false, nullable: false
      field :created_at_unix, -> { Integer }, optional: false, nullable: false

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
