# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class EditVoiceRequest < ::Elevenlabs::Internal::Types::Model
        # ID of the voice to be used. You can use the [Get voices](/docs/api-reference/voices/search) endpoint list all the available voices.
        field :voice_id, -> { String }, optional: false, nullable: false
        # The name that identifies this voice. This will be displayed in the dropdown of the website.
        field :name, -> { String }, optional: false, nullable: false
        # Audio files to add to the voice
        field :files, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
        # If set will remove background noise for voice samples using our audio isolation model. If the samples do not include background noise, it can make the quality worse.
        field :remove_background_noise, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # A description of the voice.
        field :description, -> { String }, optional: true, nullable: true
        # Labels for the voice. Keys can be language, accent, gender, or age.
        field :labels, -> { ::Elevenlabs::Voices::Types::EditVoiceRequestLabels }, optional: true, nullable: true
        # Run synchronous LLM moderation over the voice name and description when they change. Has no effect unless the voice_library_metadata_moderation feature flag is enabled for the user.
        field :moderate_metadata, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
