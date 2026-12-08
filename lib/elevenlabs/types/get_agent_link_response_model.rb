# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetAgentLinkResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the agent
      field :agent_id, -> { String }, optional: false, nullable: false
      # The token data for the agent
      field :token, -> { ::Elevenlabs::Types::ConversationTokenResponseModel }, optional: true, nullable: true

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
