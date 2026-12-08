# frozen_string_literal: true

module Elevenlabs
  module Music
    module Types
      class BodyUploadMusicV1MusicUploadPost < ::Elevenlabs::Internal::Types::Model
        # The audio file to upload.
        field :file, -> { String }, optional: false, nullable: false
        # Whether to generate and return the composition plan for the uploaded song. Pass a model id (`music_v1`, `music_v2` or `music_v2_5`) to control which composition plan format is returned. Passing `true`/`false` is deprecated; `true` defaults to the `music_v1` plan format. Enabling this will increase the latency.
        field :extract_composition_plan, -> { ::Elevenlabs::Music::Types::BodyUploadMusicV1MusicUploadPostExtractCompositionPlan }, optional: true, nullable: false
        # Whether to transcribe the uploaded song and return word-level timestamps. If True, the response will include words_timestamps but will increase the latency.
        field :with_timestamps, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Whether to return the visual waveform of the uploaded song.
        field :with_waveform_visual, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
