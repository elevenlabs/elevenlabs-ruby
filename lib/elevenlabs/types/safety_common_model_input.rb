# frozen_string_literal: true

module Elevenlabs
  module Types
    # Safety object that has the information of safety evaluations based on used voice.
    class SafetyCommonModelInput < ::Elevenlabs::Internal::Types::Model
      # Safety evaluation of the agent. Prompt and first message is taken into account.
      # The unsafe reason is provided from the evaluation
      field :ivc, -> { ::Elevenlabs::Types::SafetyEvaluation }, optional: true, nullable: false
      # Safety evaluation of the agent. Prompt and first message is taken into account.
      # The unsafe reason is provided from the evaluation
      field :non_ivc, -> { ::Elevenlabs::Types::SafetyEvaluation }, optional: true, nullable: false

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
