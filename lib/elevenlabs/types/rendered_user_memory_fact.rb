# frozen_string_literal: true

module Elevenlabs
  module Types
    class RenderedUserMemoryFact < ::Elevenlabs::Internal::Types::Model
      # ID of the fact, to delete it on its own.
      field :id, -> { String }, optional: false, nullable: false
      # What the fact is about, e.g. `diet`.
      field :attribute, -> { String }, optional: false, nullable: false
      # The fact itself, e.g. `Is vegetarian.`
      field :text, -> { String }, optional: false, nullable: false
      # When it became true, or for an event when it happened.
      field :valid_from, -> { String }, optional: true, nullable: true
      # When it stopped being true.
      field :valid_to, -> { String }, optional: true, nullable: true
      # When agents learned it.
      field :learned_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # When agents stopped believing it. Unset while still believed.
      field :invalidated_at_unix_secs, -> { Integer }, optional: true, nullable: true
      # How many times the user has said it.
      field :reference_count, -> { Integer }, optional: false, nullable: false
      # The latest conversation in which the user said it.
      field :last_seen_conversation_id, -> { String }, optional: false, nullable: false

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
