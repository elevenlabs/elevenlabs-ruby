# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Widget
      module Avatar
        module Types
          class BodyPostAgentAvatarV1ConvaiAgentsAgentIDAvatarPost < ::Elevenlabs::Internal::Types::Model
            # The id of an agent. This is returned on agent creation.
            field :agent_id, -> { String }, optional: false, nullable: false
            # An image file to be used as the agent's avatar.
            field :avatar_file, -> { String }, optional: false, nullable: false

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
