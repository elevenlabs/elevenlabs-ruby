# frozen_string_literal: true

module Elevenlabs
  module Types
    class PhoneNumberAgentInfo < ::Elevenlabs::Internal::Types::Model
      # The ID of the agent
      field :agent_id, -> { String }, optional: false, nullable: false
      # The name of the agent
      field :agent_name, -> { String }, optional: false, nullable: false
      # Environment to use for resolving environment variables on calls to this number.
      field :environment, -> { String }, optional: true, nullable: true
      # Agent branch to use for calls to this number.
      field :branch_id, -> { String }, optional: true, nullable: true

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
