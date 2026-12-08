# frozen_string_literal: true

module Elevenlabs
  module Types
    # Experiment membership recorded on a conversation.
    class ExperimentAssignment < ::Elevenlabs::Internal::Types::Model
      # Experiment key.
      field :key, -> { String }, optional: false, nullable: false
      # Variant identifier: the branch id for server_branch, or the client-supplied variant for client_declared.
      field :variant, -> { String }, optional: false, nullable: false
      field :source, -> { ::Elevenlabs::Types::ExperimentAssignmentSource }, optional: false, nullable: false
      # The AgentExperiment id, when the assignment maps to a registered experiment.
      field :experiment_id, -> { String }, optional: true, nullable: true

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
