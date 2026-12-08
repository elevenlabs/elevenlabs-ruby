# frozen_string_literal: true

module Elevenlabs
  module Types
    # Whether an agent remembers its end users, and how much of it it carries.
    class UserMemorySettingsOutput < ::Elevenlabs::Internal::Types::Model
      # Whether this agent reads and writes what it remembers about its users. User memories are for business or professional use only, and their use is covered by the ElevenLabs Data Processing Addendum. Each agent remembers its users apart: no agent reads what another learned. Memories are built from the agent's stored conversations, so a value its conversation history redaction removes is never remembered. Keeping special category data in memories requires a lawful basis and the notices and consents the DPA and the ElevenAgent Terms require; health data also requires a HIPAA BAA that permits processing it. Tell end users that the agent remembers them across conversations and give them a way to opt out; erase a user's memories with the Erase User Memory endpoint.
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # How much of a user's history an agent carries into the prompt.
      field :scale, -> { ::Elevenlabs::Types::UserMemoryScale }, optional: true, nullable: false
      # Which end users an agent feature recognizes. Each feature that acts for an end
      # user embeds its own, with its own default.
      field :identity_policy, -> { ::Elevenlabs::Types::IdentityPolicyOutput }, optional: true, nullable: false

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
