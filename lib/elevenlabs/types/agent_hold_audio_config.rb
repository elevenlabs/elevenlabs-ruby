# frozen_string_literal: true

module Elevenlabs
  module Types
    # Custom hold audio played on loop to callers waiting in the agent's queue.
    #
    # Set by uploading a file through the agent hold-audio endpoint. Values sent in
    # agent create or update requests are ignored.
    class AgentHoldAudioConfig < ::Elevenlabs::Internal::Types::Model
      # Storage path of the uploaded clip
      field :audio_path, -> { String }, optional: false, nullable: false
      # Public CDN URL of the uploaded clip
      field :audio_url, -> { String }, optional: false, nullable: false
      # Filename of the uploaded clip as provided by the user
      field :original_filename, -> { String }, optional: false, nullable: false
      # Duration of the uploaded clip in seconds
      field :duration_secs, -> { Float }, optional: false, nullable: false
      # Size of the uploaded clip in bytes
      field :size_bytes, -> { Integer }, optional: false, nullable: false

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
