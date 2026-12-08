# frozen_string_literal: true

module Elevenlabs
  module Types
    class RecordingResponse < ::Elevenlabs::Internal::Types::Model
      # The ID of the recording.
      field :recording_id, -> { String }, optional: false, nullable: false
      # The MIME type of the recording.
      field :mime_type, -> { String }, optional: false, nullable: false
      # The size of the recording in bytes.
      field :size_bytes, -> { Integer }, optional: false, nullable: false
      # The date of the recording in Unix time.
      field :upload_date_unix, -> { Integer }, optional: false, nullable: false
      # The transcription of the recording.
      field :transcription, -> { String }, optional: false, nullable: false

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
