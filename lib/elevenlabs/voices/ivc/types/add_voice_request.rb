# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Ivc
      module Types
        class AddVoiceRequest < ::Elevenlabs::Internal::Types::Model
          # The name that identifies this voice. This will be displayed in the dropdown of the website.
          field :name, -> { String }, optional: false, nullable: false
          # A list of file paths to audio recordings intended for voice cloning.
          field :files, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
          # If set will remove background noise for voice samples using our audio isolation model. If the samples do not include background noise, it can make the quality worse.
          field :remove_background_noise, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
          # A description of the voice.
          field :description, -> { String }, optional: true, nullable: true
          # Labels for the voice. Keys can be language, accent, gender, or age.
          field :labels, -> { ::Elevenlabs::Voices::Ivc::Types::AddVoiceRequestLabels }, optional: true, nullable: true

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
