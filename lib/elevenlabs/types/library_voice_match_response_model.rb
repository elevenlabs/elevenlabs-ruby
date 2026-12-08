# frozen_string_literal: true

module Elevenlabs
  module Types
    # A Voice Library voice the uploaded audio matched, offered in place of the clone.
    class LibraryVoiceMatchResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the matched Voice Library voice.
      field :library_voice_id, -> { String }, optional: false, nullable: false
      # The public owner ID of the Voice Library voice. Pass it with library_voice_id to POST /v1/voices/add/{public_user_id}/{voice_id} to add the voice.
      field :public_owner_id, -> { String }, optional: false, nullable: false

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
