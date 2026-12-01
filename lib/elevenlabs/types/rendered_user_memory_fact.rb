# frozen_string_literal: true

module Elevenlabs
  module Types
    class RenderedUserMemoryFact < ::Elevenlabs::Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
      field :attribute, -> { String }, optional: false, nullable: false
      field :text, -> { String }, optional: false, nullable: false
      field :valid_from, -> { String }, optional: true, nullable: true
      field :valid_to, -> { String }, optional: true, nullable: true
      field :learned_at_unix_secs, -> { Integer }, optional: false, nullable: false
      field :invalidated_at_unix_secs, -> { Integer }, optional: true, nullable: true
      field :reference_count, -> { Integer }, optional: false, nullable: false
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
