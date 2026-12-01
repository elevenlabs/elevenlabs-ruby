# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentSpeaker < ::Elevenlabs::Internal::Types::Model
      field :agent_speaker_event, -> { ::Elevenlabs::Types::AgentSpeakerAgentSpeakerEvent }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::AgentSpeakerType }, optional: true, nullable: false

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
