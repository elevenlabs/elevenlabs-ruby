# frozen_string_literal: true

module Elevenlabs
  module Agents
    module UserMemory
      module Types
        class EraseUserMemoryRequestModel < ::Elevenlabs::Internal::Types::Model
          # The id of an agent.
          field :agent_id, -> { String }, optional: false, nullable: false
          # ID of the end user whose memory the agent is to erase. Find it from the `user_id` your conversation initiation data sent with Find Agents User By Identity.
          field :user_id, -> { String }, optional: false, nullable: false
          # True turns the agent's memory off for this user in future conversations, false turns it back on. Left out, the user's current setting is kept.
          field :opt_out, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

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
