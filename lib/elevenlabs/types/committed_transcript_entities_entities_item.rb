# frozen_string_literal: true

module Elevenlabs
  module Types
    class CommittedTranscriptEntitiesEntitiesItem < ::Elevenlabs::Internal::Types::Model
      # The text that was identified as an entity.
      field :text, -> { String }, optional: false, nullable: false
      # The type of entity detected (e.g., 'credit_card', 'email_address', 'person_name').
      field :entity_type, -> { String }, optional: false, nullable: false
      # Start character position in the transcript text.
      field :start_char, -> { Integer }, optional: false, nullable: false
      # End character position in the transcript text.
      field :end_char, -> { Integer }, optional: false, nullable: false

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
