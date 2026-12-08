# frozen_string_literal: true

module Elevenlabs
  module Types
    class DialogueInputResponseModel < ::Elevenlabs::Internal::Types::Model
      # The text of the dialogue input line.
      field :text, -> { String }, optional: false, nullable: false
      # The ID of the voice used for this dialogue input line.
      field :voice_id, -> { String }, optional: false, nullable: false
      # The name of the voice used for this dialogue input line.
      field :voice_name, -> { String }, optional: false, nullable: false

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
