# frozen_string_literal: true

module Elevenlabs
  module Types
    class PostAgentHoldAudioResponseModel < ::Elevenlabs::Internal::Types::Model
      field :agent_id, -> { String }, optional: false, nullable: false
      # Custom hold audio played on loop to callers waiting in the agent's queue.
      #
      # Set by uploading a file through the agent hold-audio endpoint. Values sent in
      # agent create or update requests are ignored.
      field :hold_audio, -> { ::Elevenlabs::Types::AgentHoldAudioConfig }, optional: false, nullable: false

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
