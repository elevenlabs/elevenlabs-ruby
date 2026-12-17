# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceDesignRequest < ::Elevenlabs::Internal::Types::Model
      # Description to use for the created voice.
      field :voice_description, -> { String }, optional: false, nullable: false
      # Text to generate, text length has to be between 100 and 1000.
      field :text, -> { String }, optional: true, nullable: true
      # Whether to automatically generate a text suitable for the voice description.
      field :auto_generate_text, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Controls the volume level of the generated voice. -1 is quietest, 1 is loudest, 0 corresponds to roughly -24 LUFS. Not supported with eleven_ttv_v4; describe the loudness in the voice description instead, such as 'a soft, whispery voice'.
      field :loudness, -> { Float }, optional: true, nullable: false
      # Higher quality results in better voice output but less variety.
      field :quality, -> { Float }, optional: true, nullable: false
      # Random number that controls the voice generation. Same seed with same inputs produces same voice.
      field :seed, -> { Integer }, optional: true, nullable: true
      # Controls how closely the AI follows the prompt. Lower numbers give the AI more freedom to be creative, while higher numbers force it to stick more to the prompt. High numbers can cause voice to sound artificial or robotic. We recommend to use longer, more detailed prompts at lower Guidance Scale. With eleven_ttv_v4, values are limited to 2.5 to 7.5, and remixes don't use it.
      field :guidance_scale, -> { Float }, optional: true, nullable: false
      # Whether to enhance the voice description using AI to add more detail and improve voice generation quality. When enabled, the system will automatically expand simple prompts into more detailed voice descriptions. Defaults to False
      field :should_enhance, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(voice_description, 'voice_description', min_length: 20, max_length: 1000)
        ::Elevenlabs::Validator.validate_string!(text, 'text', min_length: 100, max_length: 1000)
        Validator.validate_number!(loudness, 'loudness', min: -1, max: 1)
        Validator.validate_number!(quality, 'quality', min: -1, max: 1)
        ::Elevenlabs::Validator.validate_integer!(seed, 'seed', min: 0, max: 2_147_483_647)
        Validator.validate_number!(guidance_scale, 'guidance_scale', min: 0, max: 100)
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
