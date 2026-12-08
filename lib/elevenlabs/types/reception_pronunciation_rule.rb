# frozen_string_literal: true

module Elevenlabs
  module Types
    # How the receptionist should say one word (or phrase) on calls.
    #
    # The rule rewrites only what the receptionist *says* — transcripts, messages
    # and everything written keep the original spelling.
    class ReceptionPronunciationRule < ::Elevenlabs::Internal::Types::Model
      field :word, -> { String }, optional: false, nullable: false
      field :pronunciation, -> { String }, optional: false, nullable: false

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
