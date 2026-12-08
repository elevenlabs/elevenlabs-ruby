# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Realtime
      module Types
        class SetConversationGroupRequestModel < ::Elevenlabs::Internal::Types::Model
          # The id of a realtime conversation.
          field :conversation_id, -> { String }, optional: false, nullable: false
          # The conversation group to place the conversation in. A conversation belongs to at most one group, so this moves it out of any current group.
          field :conversation_group_id, -> { String }, optional: false, nullable: false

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
