# frozen_string_literal: true

module Elevenlabs
  module Types
    class EditedTranscript < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { String }, optional: true, nullable: false
      # Zero-based audio channel index, present on multichannel sessions.
      field :channel_index, -> { Integer }, optional: true, nullable: true
      # The committed transcript text the edit instruction was applied to.
      field :text, -> { String }, optional: false, nullable: false
      # The edited transcript text. If no edits were made it will be identical to the `text` field.
      field :edited_text, -> { String }, optional: false, nullable: false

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
