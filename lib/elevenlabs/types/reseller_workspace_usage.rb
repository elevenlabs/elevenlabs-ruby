# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerWorkspaceUsage < ::Elevenlabs::Internal::Types::Model
      field :channels, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerChannelUsage] }, optional: false, nullable: false
      field :llm_tokens, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerLlmTokenUsage] }, optional: false, nullable: false
      field :workspace_id, -> { String }, optional: false, nullable: false
      field :business_name, -> { String }, optional: false, nullable: false
      # Your own key-value pairs for the workspace.
      field :metadata, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Numbers assigned to the business's receptionists now.
      field :phone_numbers, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # The business's totals split by receptionist.
      field :receptionists, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerReceptionistUsage] }, optional: false, nullable: false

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
