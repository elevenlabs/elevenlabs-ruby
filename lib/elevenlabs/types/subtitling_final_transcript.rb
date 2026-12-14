# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubtitlingFinalTranscript < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SubtitlingFinalTranscriptMessageType }, optional: false, nullable: false
      field :text, -> { String }, optional: false, nullable: false
      # The detected language of the segment's speech, as an ISO 639 code (for example `en`, `zh` or `yue`), detected the same way as the realtime speech-to-text `language_code`. Null when the language could not be determined.
      field :language_code, -> { String }, optional: true, nullable: false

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
