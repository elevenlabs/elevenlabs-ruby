# frozen_string_literal: true

module Elevenlabs
  module Types
    # The cue still being filled. Each one replaces the previous message with the same
    # `cue_index` and only adds text at the end, though line breaks may move as the cue
    # fills. A cue gets zero or more of these before its `committed_subtitle`, so it can
    # arrive already committed.
    class SubtitlingPartialSubtitle < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SubtitlingPartialSubtitleMessageType }, optional: false, nullable: false
      # The cue's position in the session, counting from 0.
      field :cue_index, -> { Integer }, optional: false, nullable: false
      # The cue's text, one entry per line.
      field :lines, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # When to show the cue, in milliseconds since the session_started message. It doesn't change after the cue's first message.
      field :start_ms, -> { Integer }, optional: false, nullable: false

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
