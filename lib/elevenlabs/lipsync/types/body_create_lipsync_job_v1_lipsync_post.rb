# frozen_string_literal: true

module Elevenlabs
  module Lipsync
    module Types
      class BodyCreateLipsyncJobV1LipsyncPost < ::Elevenlabs::Internal::Types::Model
        # The video to lipsync, of at most 3 GiB and 60 minutes. Provide this or `video_url`, not both.
        field :video_file, -> { String }, optional: true, nullable: true
        # Public HTTP(S) URL the video is fetched from server-side, subject to the same limits as `video_file`. Provide this or `video_file`, not both.
        field :video_url, -> { String }, optional: true, nullable: true
        # Optional audio to lipsync the video to, replacing its own audio track: an audio file, or a video file whose audio track is used, of at most 3 GiB. It must not be longer than the video. Provide at most one of this or `audio_url`.
        field :audio_file, -> { String }, optional: true, nullable: true
        # Public HTTP(S) URL of optional audio to lipsync the video to, fetched server-side, subject to the same limits as `audio_file`. Provide at most one of this or `audio_file`.
        field :audio_url, -> { String }, optional: true, nullable: true
        # Identifier of the lipsync model to use.
        field :model_id, -> { ::Elevenlabs::Lipsync::Types::BodyCreateLipsyncJobV1LipsyncPostModelId }, optional: true, nullable: false
        # Optional free-form string (at most 500 characters) to identify the job on your end. Stored and echoed back verbatim; it does not affect the lipsync.
        field :reference, -> { String }, optional: true, nullable: true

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
