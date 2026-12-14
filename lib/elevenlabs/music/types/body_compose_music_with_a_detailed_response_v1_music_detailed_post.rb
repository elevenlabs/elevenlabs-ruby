# frozen_string_literal: true

module Elevenlabs
  module Music
    module Types
      class BodyComposeMusicWithADetailedResponseV1MusicDetailedPost < ::Elevenlabs::Internal::Types::Model
        # Output format of the generated audio. Formatted as codec_sample_rate_bitrate. Use "auto" (the default) to let the API pick the best format for the selected model: mp3_44100_128 for v1 models and mp3_48000_192 for v2 models.
        field :output_format, -> { ::Elevenlabs::Music::Types::ComposeDetailedMusicRequestOutputFormat }, optional: true, nullable: true
        # When enable_logging is set to false zero retention mode will be used for the request. Zero retention mode may only be used by enterprise customers.
        field :enable_logging, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # A simple text prompt to generate a song from. Cannot be used in conjunction with `composition_plan`.
        field :prompt, -> { String }, optional: true, nullable: true
        # A detailed composition plan to guide music generation. Cannot be used in conjunction with `prompt`.
        field :composition_plan, -> { ::Elevenlabs::Music::Types::BodyComposeMusicWithADetailedResponseV1MusicDetailedPostCompositionPlan }, optional: true, nullable: true
        # The length of the song to generate in milliseconds. Used only in conjunction with `prompt`. Must be between 3000ms and 600000ms. Optional - if not provided, the model will choose a length based on the prompt.
        field :music_length_ms, -> { Integer }, optional: true, nullable: true
        field :model_id, -> { ::Elevenlabs::Types::MusicModelId }, optional: true, nullable: false
        # Random seed to initialize the music generation process. Providing the same seed with the same parameters can help achieve more consistent results, but exact reproducibility is not guaranteed and outputs may change across system updates. Cannot be used in conjunction with prompt.
        field :seed, -> { Integer }, optional: true, nullable: true
        # If true, guarantees that the generated song will be instrumental. If false, the song may or may not be instrumental depending on the `prompt`. Can only be used with `prompt`.
        field :force_instrumental, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # The ID of the finetune to use for the generation
        field :finetune_id, -> { String }, optional: true, nullable: true
        # How strongly the finetune influences the generation. Defaults to 1.0 (full strength). Lower values soften the influence of the finetune, leaving more room for prompt-level steering. Only meaningful when `finetune_id` is also provided.
        field :finetune_strength, -> { Float }, optional: true, nullable: false
        # Controls how strictly section durations in the `composition_plan` are enforced. Only used with `composition_plan` and only applies to `music_v1`; for `music_v2` and `music_v2_5` section durations are always enforced and this is ignored. When false for `music_v1`, the model may adjust individual section durations for better quality and latency, while preserving the total song duration from the plan.
        field :respect_sections_durations, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to store the generated song for inpainting.
        field :store_for_inpainting, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to return the timestamps of the words in the generated song.
        field :with_timestamps, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to return the visual waveform of the generated song.
        field :with_waveform_visual, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to sign the generated song with C2PA. Applicable only for mp3 files.
        field :sign_with_c2pa, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

        def validate!
          ::Elevenlabs::Validator.validate_string!(prompt, 'prompt', max_length: 4100)
          ::Elevenlabs::Validator.validate_integer!(music_length_ms, 'music_length_ms', min: 3000, max: 600_000)
          ::Elevenlabs::Validator.validate_integer!(seed, 'seed', min: 0, max: 2_147_483_647)
          ::Elevenlabs::Validator.validate_string!(finetune_id, 'finetune_id', max_length: 100)
          Validator.validate_number!(finetune_strength, 'finetune_strength', max: 1)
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
