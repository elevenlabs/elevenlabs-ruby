# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tools
      module Types
        class DeleteToolsRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the requested tool.
          field :tool_id, -> { String }, optional: false, nullable: false

          # If set to true, the tool will be deleted regardless of whether it is used by any agents and it will be removed from the dependent agents and branches.
          field :force, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        end
      end
    end
  end
end
