# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerReceptionistUsage < ::Elevenlabs::Internal::Types::Model
      field :channels, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerChannelUsage] }, optional: false, nullable: false
      field :llm_tokens, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerLlmTokenUsage] }, optional: false, nullable: false
      # The receptionist; null for usage recorded before receptionists were stored.
      field :agent_id, -> { String }, optional: false, nullable: true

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
