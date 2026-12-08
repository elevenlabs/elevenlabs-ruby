# frozen_string_literal: true

module Elevenlabs
  module Studio
    module Types
      class BodyCreatePodcastV1StudioPodcastsPost < ::Elevenlabs::Internal::Types::Model
        # Used for moderation. Your workspace must be allowlisted to use this feature.
        field :safety_identifier, -> { String }, optional: true, nullable: true, api_name: 'safety-identifier'
        # The ID of the model to be used for this Studio project, you can query GET /v1/models to list all available models.
        field :model_id, -> { String }, optional: false, nullable: false
        # The type of podcast to generate. Can be 'conversation', an interaction between two voices, or 'bulletin', a monologue.
        field :mode, -> { ::Elevenlabs::Studio::Types::BodyCreatePodcastV1StudioPodcastsPostMode }, optional: false, nullable: false
        # The source content for the Podcast.
        field :source, -> { ::Elevenlabs::Studio::Types::BodyCreatePodcastV1StudioPodcastsPostSource }, optional: false, nullable: false
        # Output quality of the generated audio. Must be one of:
        # 'standard' - standard output format, 128kbps with 44.1kHz sample rate.
        # 'high' - high quality output format, 192kbps with 44.1kHz sample rate and major improvements on our side.
        # 'ultra' - ultra quality output format, 192kbps with 44.1kHz sample rate and highest improvements on our side.
        # 'ultra_lossless' - ultra quality output format, 705.6kbps with 44.1kHz sample rate and highest improvements on our side in a fully lossless format.
        # If not provided, defaults to the highest quality preset available on your subscription tier.
        field :quality_preset, -> { ::Elevenlabs::Types::QualityPresetType }, optional: true, nullable: true
        # Duration of the generated podcast. Must be one of:
        # short - produces podcasts shorter than 3 minutes.
        # default - produces podcasts roughly between 3-7 minutes.
        # long - produces podcasts longer than 7 minutes.
        field :duration_scale, -> { ::Elevenlabs::Studio::Types::BodyCreatePodcastV1StudioPodcastsPostDurationScale }, optional: true, nullable: false
        # An optional language of the Studio project. Two-letter language code (ISO 639-1).
        field :language, -> { String }, optional: true, nullable: true
        # The intro text that will always be added to the beginning of the podcast.
        field :intro, -> { String }, optional: true, nullable: true
        # The outro text that will always be added to the end of the podcast.
        field :outro, -> { String }, optional: true, nullable: true
        # Additional instructions prompt for the podcast generation used to adjust the podcast's style and tone.
        field :instructions_prompt, -> { String }, optional: true, nullable: true
        # A brief summary or highlights of the Studio project's content, providing key points or themes. This should be between 10 and 70 characters.
        field :highlights, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
        # A url that will be called by our service when the Studio project is converted. Request will contain a json blob containing the status of the conversion
        #     Messages:
        #     1. When project was converted successfully:
        #     {
        #       type: "project_conversion_status",
        #       event_timestamp: 1234567890,
        #       data: {
        #         request_id: "1234567890",
        #         project_id: "21m00Tcm4TlvDq8ikWAM",
        #         conversion_status: "success",
        #         project_snapshot_id: "22m00Tcm4TlvDq8ikMAT",
        #         error_details: None,
        #       }
        #     }
        #     2. When project conversion failed:
        #     {
        #       type: "project_conversion_status",
        #       event_timestamp: 1234567890,
        #       data: {
        #         request_id: "1234567890",
        #         project_id: "21m00Tcm4TlvDq8ikWAM",
        #         conversion_status: "error",
        #         project_snapshot_id: None,
        #         error_details: "Error details if conversion failed"
        #       }
        #     }
        #
        #     3. When chapter was converted successfully:
        #     {
        #       type: "chapter_conversion_status",
        #       event_timestamp: 1234567890,
        #       data: {
        #         request_id: "1234567890",
        #         project_id: "21m00Tcm4TlvDq8ikWAM",
        #         chapter_id: "22m00Tcm4TlvDq8ikMAT",
        #         conversion_status: "success",
        #         chapter_snapshot_id: "23m00Tcm4TlvDq8ikMAV",
        #         error_details: None,
        #       }
        #     }
        #     4. When chapter conversion failed:
        #     {
        #       type: "chapter_conversion_status",
        #       event_timestamp: 1234567890,
        #       data: {
        #         request_id: "1234567890",
        #         project_id: "21m00Tcm4TlvDq8ikWAM",
        #         chapter_id: "22m00Tcm4TlvDq8ikMAT",
        #         conversion_status: "error",
        #         chapter_snapshot_id: None,
        #         error_details: "Error details if conversion failed"
        #       }
        #     }
        field :callback_url, -> { String }, optional: true, nullable: true
        # This parameter controls text normalization with four modes: 'auto', 'on', 'apply_english' and 'off'.
        #     When set to 'auto', the system will automatically decide whether to apply text normalization
        #     (e.g., spelling out numbers). With 'on', text normalization will always be applied, while
        #     with 'off', it will be skipped. 'apply_english' is the same as 'on' but will assume that text is in English.
        field :apply_text_normalization, -> { ::Elevenlabs::Studio::Types::BodyCreatePodcastV1StudioPodcastsPostApplyTextNormalization }, optional: true, nullable: true

        def validate!
          ::Elevenlabs::Validator.validate_string!(language, 'language', min_length: 2, max_length: 2)
          ::Elevenlabs::Validator.validate_string!(intro, 'intro', max_length: 1500)
          ::Elevenlabs::Validator.validate_string!(outro, 'outro', max_length: 1500)
          ::Elevenlabs::Validator.validate_string!(instructions_prompt, 'instructions_prompt', max_length: 3000)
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
