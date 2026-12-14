# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubtitlingPartialTranscript < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SubtitlingPartialTranscriptMessageType }, optional: false, nullable: false
      field :text, -> { String }, optional: false, nullable: false
      # The language of the speech so far in the current segment. Null until the text is long enough to tell and the same language has been seen on consecutive partials. The final transcript's language_code is authoritative.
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
