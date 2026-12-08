# frozen_string_literal: true

module Elevenlabs
  module SpeechToText
    module Types
      class BodySpeechToTextV1SpeechToTextPost < ::Elevenlabs::Internal::Types::Model
        # A single-use authentication token created via POST /v1/single-use-token/batch_scribe. This token can only be used once and expires after 15 minutes. Alternative to API key or bearer token authentication for frontend clients.
        field :token, -> { String }, optional: true, nullable: true
        # When enable_logging is set to false zero retention mode will be used for the request. This will mean log and transcript storage features are unavailable for this request. Zero retention mode may only be used by enterprise customers.
        field :enable_logging, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # The ID of the model to use for transcription.
        field :model_id, -> { String }, optional: false, nullable: false
        # The file to transcribe (100ms minimum audio length). All major audio and video formats are supported. Exactly one of the file or cloud_storage_url parameters must be provided. The file size must be less than 5.0GB.
        field :file, -> { String }, optional: true, nullable: true
        # An ISO-639-1 or ISO-639-3 language_code corresponding to the language of the audio file. Can sometimes improve transcription performance if known beforehand. Defaults to null, in this case the language is predicted automatically.
        field :language_code, -> { String }, optional: true, nullable: true
        # Additional ISO-639-1 or ISO-639-3 language codes that may be present in the audio, alongside language_code. Improves transcription accuracy for multilingual audio. Supported by scribe_v3.
        field :secondary_language_codes, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
        # How numbers are formatted in the transcript: 'digits' (e.g. '42') or 'words' (e.g. 'forty-two'). Supported by scribe_v3.
        field :numbers_format, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostNumbersFormat }, optional: true, nullable: true
        # Natural-language instruction applied to the final transcript (max 2000 characters). The edited text is returned in 'edited_transcript' alongside the original transcript. Cannot be combined with entity_detection, entity_redaction or use_multi_channel. Usage of this parameter will incur an additional 30% surcharge on the base transcription cost, billed for at least 10 seconds of audio.
        field :transcript_edit, -> { String }, optional: true, nullable: true
        # Whether to tag audio events like (laughter), (footsteps), etc. in the transcription.
        field :tag_audio_events, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # The maximum amount of speakers talking in the uploaded file. Can help with predicting who speaks when. The maximum amount of speakers that can be predicted is 32. Defaults to null, in this case the amount of speakers is set to the maximum value the model supports.
        field :num_speakers, -> { Integer }, optional: true, nullable: true
        # The granularity of the timestamps in the transcription. 'word' provides word-level timestamps and 'character' provides character-level timestamps per word.
        field :timestamps_granularity, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostTimestampsGranularity }, optional: true, nullable: false
        # Whether to annotate which speaker is currently talking in the uploaded file.
        field :diarize, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Diarization threshold to apply during speaker diarization. A higher value means there will be a lower chance of one speaker being diarized as two different speakers but also a higher chance of two different speakers being diarized as one speaker (less total speakers predicted). A low value means there will be a higher chance of one speaker being diarized as two different speakers but also a lower chance of two different speakers being diarized as one speaker (more total speakers predicted). Can only be set when diarize=True and num_speakers=None. Defaults to None, in which case we will choose a threshold based on the model_id (0.22 usually).
        field :diarization_threshold, -> { Float }, optional: true, nullable: true
        field :additional_formats, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ExportOptions] }, optional: true, nullable: false
        # The format of input audio. Options are 'pcm_s16le_16' or 'other' For `pcm_s16le_16`, the input audio must be 16-bit PCM at a 16kHz sample rate, single channel (mono), and little-endian byte order. Latency will be lower than with passing an encoded waveform.
        field :file_format, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostFileFormat }, optional: true, nullable: false
        # The URL of an audio or video file to transcribe. Supports hosted video or audio files, YouTube video URLs, TikTok video URLs, and other video hosting services.
        field :source_url, -> { String }, optional: true, nullable: true
        # Whether to send the transcription result to configured speech-to-text webhooks.  If set the request will return early without the transcription, which will be delivered later via webhook.
        field :webhook, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Optional specific webhook ID to send the transcription result to. Only valid when webhook is set to true. If not provided, transcription will be sent to all configured speech-to-text webhooks.
        field :webhook_id, -> { String }, optional: true, nullable: true
        # Controls the randomness of the transcription output. Accepts values between 0.0 and 2.0, where higher values result in more diverse and less deterministic results. If omitted, we will use a temperature based on the model you selected which is usually 0.
        field :temperature, -> { Float }, optional: true, nullable: true
        # If specified, our system will make a best effort to sample deterministically, such that repeated requests with the same seed and parameters should return the same result. Determinism is not guaranteed. Must be an integer between 0 and 2147483647.
        field :seed, -> { Integer }, optional: true, nullable: true
        # Whether the audio file contains multiple channels where each channel contains a single speaker. When enabled, each channel is transcribed independently. By default a separate transcript is returned per channel; set multichannel_output_style='combined' to instead receive a single transcript with all channels merged and sorted by time. Each word in the response includes a 'channel_index' field indicating which channel it was spoken on. A maximum of 5 channels is supported. Each channel is billed independently at the full audio duration, so cost scales linearly with the number of channels.
        field :use_multi_channel, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Controls the response shape when use_multi_channel is enabled. 'separate' (default) returns one transcript per channel under 'transcripts'. 'combined' merges all channels into a single transcript whose words are sorted by start time, each carrying a 'channel_index' - matching the single-channel response shape. 'combined' requires timestamps (timestamps_granularity must not be 'none') and does not support entity detection or redaction.
        field :multichannel_output_style, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostMultichannelOutputStyle }, optional: true, nullable: false
        # Optional metadata to be included in the webhook response. This should be a JSON string representing an object with a maximum depth of 2 levels and maximum size of 16KB. Useful for tracking internal IDs, job references, or other contextual information.
        field :webhook_metadata, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostWebhookMetadata }, optional: true, nullable: true
        # Detect entities in the transcript. Can be 'all' to detect all entities, a single entity type or category string, or a list of entity types/categories. Categories include 'pii', 'phi', 'pci', 'other', 'offensive_language'. When enabled, detected entities will be returned in the 'entities' field with their text, type, and character positions.
        field :entity_detection, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostEntityDetection }, optional: true, nullable: true
        # If true, the transcription will not have any filler words, false starts and non-speech sounds. Supported by scribe_v2, scribe_v2_medical and scribe_v3.
        field :no_verbatim, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to use the speaker library for identifying known speakers during diarization. When enabled and diarize is true, detected speakers will be matched against registered speakers in the workspace's speaker library.
        field :use_speaker_library, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to detect speaker roles (agent vs customer). Requires diarize=true. Cannot be used with use_multi_channel=true. When enabled, speaker_id values will be 'agent' and 'customer' instead of 'speaker_0', 'speaker_1', etc. Usage incurs an additional 10% surcharge on base transcription cost.
        field :detect_speaker_roles, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to infer the names of diarized speakers from the conversation (introductions, greetings, people addressed by name). Requires diarize=true. Cannot be used with detect_speaker_roles, use_speaker_library or entity_redaction. Not available in data residency environments. When enabled, speaker_names maps each named speaker_id to the inferred name, and additional_formats exports label named speakers by name.
        field :infer_speaker_names, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Redact entities from the transcript text. Accepts the same format as entity_detection: 'all', a category ('pii', 'phi'), or specific entity types. Must be a subset of entity_detection. When redaction is enabled, the entities field will not be returned.
        field :entity_redaction, -> { ::Elevenlabs::SpeechToText::Types::BodySpeechToTextV1SpeechToTextPostEntityRedaction }, optional: true, nullable: true
        # How to format redacted entities. 'redacted' replaces with {REDACTED}, 'entity_type' replaces with {ENTITY_TYPE}, 'enumerated_entity_type' replaces with {ENTITY_TYPE_N} where N enumerates each occurrence. Only used when entity_redaction is set.
        field :entity_redaction_mode, -> { String }, optional: true, nullable: false
        # A list of keyterms to bias the transcription towards.           The keyterms are words or phrases you want the model to recognise more accurately.           The number of keyterms cannot exceed 1000.           The length of each keyterm must be at most 50 characters.           Keyterms can contain at most 5 words (after normalisation).           For example ["hello", "world", "technical term"].           The following characters are not supported: `<`, `>`, `{`, `}`, `[`, `]`, `\`.           Usage of this parameter will incur an additional 20% surcharge on the base transcription cost.           When more than 100 keyterms are provided, a minimum billable duration of 20 seconds applies per request.
        field :keyterms, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

        def validate!
          ::Elevenlabs::Validator.validate_integer!(num_speakers, 'num_speakers', min: 1, max: 32)
          Validator.validate_number!(diarization_threshold, 'diarization_threshold', min: 0.1, max: 0.4)
          ::Elevenlabs::Validator.validate_array!(additional_formats, 'additional_formats', max_items: 10)
          Validator.validate_number!(temperature, 'temperature', min: 0, max: 2)
          ::Elevenlabs::Validator.validate_integer!(seed, 'seed', min: 0, max: 2_147_483_647)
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
