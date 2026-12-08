# frozen_string_literal: true

module Elevenlabs
  module Types
    # A reference image guiding a Veo generation, with its role.
    class VeoImageReference < ::Elevenlabs::Internal::Types::Model
      field :image, -> { ::Elevenlabs::Types::ImageReference }, optional: false, nullable: false
      # How the model uses the image: `subject` places its subject or scene elements into the video; `style` transfers its visual style.
      field :role, -> { ::Elevenlabs::Types::VeoImageReferenceRole }, optional: false, nullable: false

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
