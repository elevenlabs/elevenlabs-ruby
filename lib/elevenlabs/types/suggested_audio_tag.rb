# frozen_string_literal: true

module Elevenlabs
  module Types
    class SuggestedAudioTag < ::Elevenlabs::Internal::Types::Model
      # Audio tag to use (for best performance, 1-2 words, e.g., 'happy', 'excited')
      field :tag, -> { String }, optional: false, nullable: false
      # Optional description of when to use this tag
      field :description, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(tag, 'tag', min_length: 1, max_length: 30)
        ::Elevenlabs::Validator.validate_string!(description, 'description', max_length: 200)
      end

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
