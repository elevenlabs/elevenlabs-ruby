# frozen_string_literal: true

module Elevenlabs
  module Types
    # Names the approved Meta template to send. The server loads the template
    # itself, so the client never supplies its components.
    class SubmitWhatsAppTemplateRef < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      # The template's language code, such as `en_US`.
      field :language, -> { String }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1, max_length: 512)
        ::Elevenlabs::Validator.validate_string!(language, 'language', min_length: 1, max_length: 64)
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
