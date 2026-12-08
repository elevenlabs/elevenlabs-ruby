# frozen_string_literal: true

module Elevenlabs
  module Types
    class GenerationChunkOutput < ::Elevenlabs::Internal::Types::Model
      # The text config to be generated for this chunk. Can contain an optional section name in square brackets at the beginning, e.g. [Verse 1], lyrics lines, and inline directions in curly braces, e.g. {scratching}. Section names must be between 1 and 100 characters. At most 30 lines are allowed, each at most 200 characters.
      field :text, -> { String }, optional: false, nullable: false
      # The duration of the chunk in milliseconds. Must be between 3000ms and 120000ms.
      field :duration_ms, -> { Integer }, optional: false, nullable: false
      # The styles and musical directions that should be present in this chunk. Use English language for best results. The styles for the first chunk are the most important as they set the overall tone and genre. Styles for subsequent chunks can be used to add nuance, progression, emphasis, or change the direction of the song. Aim to have at least 6-7 styles in early chunks until the direction is established. Generic styles like 'great production quality' are good default styles to append to the list.
      field :positive_styles, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # The styles and musical directions that should not be present in this chunk. Use English language for best results. Leaving empty is a good default, only use this field if you want to explicitly avoid a particular style or direction.
      field :negative_styles, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # How much the model adheres to the context of its surrounding chunks. Low adherence means the model can deviate from the context and be more creative. High adherence means the model will be more consistent with the context.
      field :context_adherence, -> { ::Elevenlabs::Types::GenerationChunkOutputContextAdherence }, optional: true, nullable: false
      # The audio reference to condition the generation on. The first chunk is the most important as it will influence the generation of all subsequent chunks. Thus, if you want to apply conditioning to the entire song, start conditioning from the first chunk.
      field :conditioning_ref, -> { ::Elevenlabs::Types::AudioRefChunk }, optional: true, nullable: false
      # How strongly the model adheres to the conditioning reference. Low strength means the model will be more creative and deviate from the reference. High strength means the model will be more consistent with the reference.
      field :condition_strength, -> { ::Elevenlabs::Types::ConditionStrength }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(text, 'text', max_length: 6132)
        ::Elevenlabs::Validator.validate_integer!(duration_ms, 'duration_ms', min: 3000, max: 120_000)
        ::Elevenlabs::Validator.validate_array!(positive_styles, 'positive_styles', max_items: 50)
        ::Elevenlabs::Validator.validate_array!(negative_styles, 'negative_styles', max_items: 50)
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
