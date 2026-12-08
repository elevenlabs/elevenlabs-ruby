# frozen_string_literal: true

module Elevenlabs
  module User
    module Types
      class GetUserRequest < ::Elevenlabs::Internal::Types::Model
        # Whether to include `picture`, the photo from the user's sign-in provider.
        field :include_picture, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      end
    end
  end
end
