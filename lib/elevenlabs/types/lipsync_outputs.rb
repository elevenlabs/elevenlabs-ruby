# frozen_string_literal: true

module Elevenlabs
  module Types
    # Signed, time-limited download URLs for a lipsync job's outputs.
    class LipsyncOutputs < ::Elevenlabs::Internal::Types::Model
      # Signed URL for the lipsynced video, in MP4. The link is valid for at least one hour after it is issued; re-read the job for a fresh one.
      field :synced_video, -> { String }, optional: true, nullable: true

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
