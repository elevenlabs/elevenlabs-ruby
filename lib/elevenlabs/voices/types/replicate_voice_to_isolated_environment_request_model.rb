# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class ReplicateVoiceToIsolatedEnvironmentRequestModel < ::Elevenlabs::Internal::Types::Model
        # Voice ID to be used, you can use https://api.elevenlabs.io/v1/voices to list all the available voices.
        field :voice_id, -> { String }, optional: false, nullable: false
        # ID of the workspace to replicate the voice into. It must belong to the same consolidated billing group as the calling workspace; the target's data residency is derived from that link.
        field :target_workspace_id, -> { String }, optional: false, nullable: false
        # When true (default) the replicated voice keeps the same voice ID in the target residency; set to false to assign a new voice ID.
        field :preserve_voice_id, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
