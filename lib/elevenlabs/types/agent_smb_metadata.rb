# frozen_string_literal: true

module Elevenlabs
  module Types
    # Identifies an agent as part of the SMB product.
    class AgentSmbMetadata < ::Elevenlabs::Internal::Types::Model
      field :agent_type, -> { ::Elevenlabs::Types::SmbAgentType }, optional: false, nullable: false
      # True for pre-signup onboarding agents that have not yet been transferred to a user workspace.
      field :is_ephemeral, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Hash of the SMB data+code inputs this agent was last regenerated against; the conversation-start drift gate. None (unstamped) regenerates once on the next conversation.
      field :source_fingerprint, -> { String }, optional: true, nullable: true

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
