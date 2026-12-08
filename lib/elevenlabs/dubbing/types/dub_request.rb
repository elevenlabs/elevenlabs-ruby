# frozen_string_literal: true

module Elevenlabs
  module Dubbing
    module Types
      class DubRequest < ::Elevenlabs::Internal::Types::Model
        # A list of file paths to audio recordings intended for voice cloning
        field :file, -> { String }, optional: true, nullable: true
        # CSV file containing transcription/translation metadata
        field :csv_file, -> { String }, optional: true, nullable: true
        # For use only with csv input
        field :foreground_audio_file, -> { String }, optional: true, nullable: true
        # For use only with csv input
        field :background_audio_file, -> { String }, optional: true, nullable: true
        # Name of the dubbing project.
        field :name, -> { String }, optional: true, nullable: true
        # URL of the source video/audio file.
        field :source_url, -> { String }, optional: true, nullable: true
        # Source language. Expects a valid iso639-1 or iso639-3 language code.
        field :source_lang, -> { String }, optional: true, nullable: false
        # The Target language to dub the content into. Expects a valid iso639-1 or iso639-3 language code.
        field :target_lang, -> { String }, optional: false, nullable: true
        # [Experimental] An accent to apply when selecting voices from the library and to use to inform translation of the dialect to prefer.
        field :target_accent, -> { String }, optional: true, nullable: true
        # Number of speakers to use for the dubbing. Set to 0 to automatically detect the number of speakers
        field :num_speakers, -> { Integer }, optional: true, nullable: false
        # Whether to apply watermark to the output video.
        field :watermark, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Start time of the source video/audio file.
        field :start_time, -> { Integer }, optional: true, nullable: true
        # End time of the source video/audio file.
        field :end_time, -> { Integer }, optional: true, nullable: true
        # Whether to use the highest resolution available.
        field :highest_resolution, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # An advanced setting. Whether to drop background audio from the final dub. This can improve dub quality where it's known that audio shouldn't have a background track such as for speeches or monologues.
        field :drop_background_audio, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # [BETA] Whether transcripts should have profanities censored with the words '[censored]'
        field :use_profanity_filter, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # Whether to prepare dub for edits in dubbing studio or edits as a dubbing resource.
        field :dubbing_studio, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # Instead of using a voice clone in dubbing, use a similar voice from the ElevenLabs Voice Library. Voices used from the library will contribute towards a workspace's custom voices limit, and if there aren't enough available slots the dub will fail. Using this feature requires the caller to have the 'add_voice_from_voice_library' permission on their workspace to access new voices.
        field :disable_voice_cloning, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
        # The mode in which to run this Dubbing job. Defaults to automatic, use manual if specifically providing a CSV transcript to use. Note that manual mode is experimental and production use is strongly discouraged.
        field :mode, -> { ::Elevenlabs::Dubbing::Types::DubRequestMode }, optional: true, nullable: false
        # Frames per second to use when parsing a CSV file for dubbing. If not provided, FPS will be inferred from timecodes.
        field :csv_fps, -> { Float }, optional: true, nullable: true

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
