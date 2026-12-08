# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Analysis
        module Types
          class RunConversationEvaluationsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the conversation
            field :conversation_id, -> { String }, optional: false, nullable: false
            # ID of the single evaluation criterion to rerun.
            field :evaluation_id, -> { String }, optional: false, nullable: false
            field :scope, -> { ::Elevenlabs::Types::AnalysisScope }, optional: true, nullable: false
            # ID of the agent whose evaluation result to rerun, for conversations that transferred between agents. If omitted, a conversation-scoped evaluation reruns for the agent that started the conversation.
            field :evaluated_agent_id, -> { String }, optional: true, nullable: true
            # Branch of `evaluated_agent_id` whose evaluation result to rerun, for conversations that visited the agent on more than one branch. If omitted, the result reruns for every branch of that agent.
            field :evaluated_branch_id, -> { String }, optional: true, nullable: true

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
    end
  end
end
