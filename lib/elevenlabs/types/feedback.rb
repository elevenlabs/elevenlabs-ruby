# frozen_string_literal: true

module Elevenlabs
  module Types
    class Feedback < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::FeedbackType }, optional: true, nullable: false
      # ID of the agent response event being rated.
      field :event_id, -> { Integer }, optional: false, nullable: false
      # Feedback score for the referenced agent response. Null clears any previously submitted feedback for the event.
      field :score, -> { ::Elevenlabs::Types::FeedbackScore }, optional: true, nullable: false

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
