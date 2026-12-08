# frozen_string_literal: true

module Elevenlabs
  module Types
    # An evaluation using the transcript and a prompt for a yes/no achieved answer
    class PromptEvaluationCriteria < ::Elevenlabs::Internal::Types::Model
      # The unique identifier for the evaluation criteria
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      # The type of evaluation criteria
      field :type, -> { ::Elevenlabs::Types::PromptEvaluationCriteriaType }, optional: true, nullable: false
      # The prompt that the agent should use to evaluate the conversation
      field :conversation_goal_prompt, -> { String }, optional: false, nullable: false
      # When evaluating the prompt, should the agent's knowledge base be used.
      field :use_knowledge_base, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :scope, -> { ::Elevenlabs::Types::AnalysisScope }, optional: true, nullable: false
      # LLM model to use for this evaluation criteria. If not set, uses agent's analysis_llm default.
      field :llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      field :scoring_mode, -> { ::Elevenlabs::Types::CriteriaScoringMode }, optional: true, nullable: false
      # Maximum value of the numeric score scale (minimum is always 0). Only used when scoring_mode is 'numeric_uniform'.
      field :max_score, -> { Integer }, optional: true, nullable: false
      # Optional free-text instructions describing how to assign values on the numeric scale. Only used when scoring_mode is 'numeric_uniform'.
      field :score_instructions, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(conversation_goal_prompt, 'conversation_goal_prompt', max_length: 2000)
        ::Elevenlabs::Validator.validate_string!(score_instructions, 'score_instructions', max_length: 2000)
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
