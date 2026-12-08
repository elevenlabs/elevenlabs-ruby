# frozen_string_literal: true

module Elevenlabs
  module Types
    # Which `campaign__` dynamic variables follow-up calls get.
    class FollowupContextPolicy < ::Elevenlabs::Internal::Types::Model
      # Pass the call type as `campaign__call_type`.
      field :call_type, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Pass the last conversation's ID as `campaign__previous_conversation_id`.
      field :previous_conversation_id, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Pass the last conversation's summary as `campaign__previous_summary`.
      field :previous_summary, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Pass the last conversation's transcript as `campaign__previous_transcript`.
      field :previous_transcript, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
