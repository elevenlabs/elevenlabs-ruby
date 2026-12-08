# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Realtime
      module Types
        # Only fields present in the request are applied; `description=None` clears it.
        class UpdateRealtimeConversationGroupRequestModel < ::Elevenlabs::Internal::Types::Model
          # The id of a realtime conversation group.
          field :conversation_group_id, -> { String }, optional: false, nullable: false
          # Name of the conversation group. Names are unique per workspace, ignoring case and extra whitespace, and at most 64 characters.
          field :title, -> { String }, optional: true, nullable: true
          # New description of the conversation group.
          field :description, -> { String }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(description, 'description', max_length: 500)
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
