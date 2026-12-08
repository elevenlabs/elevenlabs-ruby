# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentDeploymentRequestItem < ::Elevenlabs::Internal::Types::Model
      # ID of the branch to deploy
      field :branch_id, -> { String }, optional: false, nullable: false
      field :deployment_strategy, -> { ::Elevenlabs::Types::AgentDeploymentPercentageStrategy }, optional: false, nullable: false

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
