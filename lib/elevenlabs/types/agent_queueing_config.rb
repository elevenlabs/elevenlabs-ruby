# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentQueueingConfig < ::Elevenlabs::Internal::Types::Model
      # Hold callers in a wait queue when the agent is at its concurrency limit, instead of rejecting them immediately. New agents are created with queueing enabled unless this field is set explicitly.
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Maximum time a caller can wait in the queue before being rejected
      field :wait_timeout_seconds, -> { Integer }, optional: true, nullable: false
      # Custom hold audio played to queued callers; when unset, callers hear the default hold tone. Read-only: set it by uploading a file through the agent hold-audio endpoint.
      field :hold_audio, -> { ::Elevenlabs::Types::AgentHoldAudioConfig }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(wait_timeout_seconds, 'wait_timeout_seconds', max: 1800)
      end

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
