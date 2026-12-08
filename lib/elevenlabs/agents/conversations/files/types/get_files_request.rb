# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Files
        module Types
          class GetFilesRequest < ::Elevenlabs::Internal::Types::Model
            # The id of the conversation you're taking the action on.
            field :conversation_id, -> { String }, optional: false, nullable: false

            # The file ID returned when it was uploaded.
            field :file_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
