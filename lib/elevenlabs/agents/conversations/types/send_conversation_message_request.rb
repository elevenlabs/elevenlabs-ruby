# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Types
        class SendConversationMessageRequest < ::Elevenlabs::Internal::Types::Model
          # The Conversation ID
          field :conversation_id, -> { String }, optional: false, nullable: false
          # Either one `user_message`, which starts a new turn, or `client_tool_result` items, which answer the `required_actions` of the waiting turn and continue it. Calls that they leave out stay pending. Client tools wait with no timeout. While calls are pending, a `user_message` is rejected. A `user_message` can come with `contextual_update` items, at most one per `context_id`. `client_tool_result` items that answer every pending call can come with `end` updates.
          field :input, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Agents::Conversations::Types::SendConversationMessageRequestInputItem] }, optional: false, nullable: false
          # If true, return a 202 handle after the turn is admitted instead of waiting for generation to finish.
          field :background, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_array!(input, 'input', min_items: 1)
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
  end
end
