# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module Members
      module Types
        class GetUsageLimitMembersRequest < ::Elevenlabs::Internal::Types::Model
          # User ID of the target user.
          field :user_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end
