# frozen_string_literal: true

module Elevenlabs
  module Types
    # A finished cue, and the last message with its `cue_index`. Each cue is committed
    # before any message for the next, so at most one cue is open at a time, and a session
    # that ends normally commits every cue.
    #
    # The cue keeps the text its partials showed, except that its last word can move to
    # the next cue: when the text after it starts with punctuation, such as ",", that has
    # no room in this cue, the word moves with it so the next cue doesn't start with it.
    class SubtitlingCommittedSubtitle < ::Elevenlabs::Internal::Types::Model
      field :message_type, -> { ::Elevenlabs::Types::SubtitlingCommittedSubtitleMessageType }, optional: false, nullable: false
      # The cue's position in the session, counting from 0.
      field :cue_index, -> { Integer }, optional: false, nullable: false
      # The cue's text, one entry per line.
      field :lines, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # When to show the cue, in milliseconds since the session_started message. It doesn't change after the cue's first message.
      field :start_ms, -> { Integer }, optional: false, nullable: false
      # When to hide the cue, in milliseconds since the session_started message.
      field :end_ms, -> { Integer }, optional: false, nullable: false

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
