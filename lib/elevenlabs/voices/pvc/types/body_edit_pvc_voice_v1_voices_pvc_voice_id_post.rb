# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Pvc
      module Types
        class BodyEditPvcVoiceV1VoicesPvcVoiceIDPost < ::Elevenlabs::Internal::Types::Model
          # Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
          field :voice_id, -> { String }, optional: false, nullable: false
          # The name that identifies this voice. This will be displayed in the dropdown of the website.
          field :name, -> { String }, optional: true, nullable: false
          # Language used in the samples.
          field :language, -> { String }, optional: true, nullable: false
          # Description to use for the created voice.
          field :description, -> { String }, optional: true, nullable: true
          # Labels for the voice. Keys can be language, accent, gender, or age.
          field :labels, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(name, 'name', max_length: 100)
            ::Elevenlabs::Validator.validate_string!(description, 'description', max_length: 500)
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
  end
end
