# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Feedback
        module Types
          class ConversationFeedbackRequestModel < ::Elevenlabs::Internal::Types::Model
            # The id of the conversation you're taking the action on.
            field :conversation_id, -> { String }, optional: false, nullable: false
            # Either 'like' or 'dislike' to indicate the feedback for the conversation.
            field :feedback, -> { ::Elevenlabs::Types::UserFeedbackScore }, optional: true, nullable: false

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
