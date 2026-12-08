# frozen_string_literal: true

module Elevenlabs
  module Types
    # Public workspace member fields exposed via GET /v1/workspace/members.
    class WorkspaceMemberResponseModel < ::Elevenlabs::Internal::Types::Model
      # The user ID of the workspace member.
      field :user_id, -> { String }, optional: false, nullable: false
      # The email address of the workspace member.
      field :email, -> { String }, optional: false, nullable: false
      # The first name of the workspace member, if available.
      field :first_name, -> { String }, optional: false, nullable: true
      # The seat type (role) of the workspace member.
      field :seat_type, -> { ::Elevenlabs::Types::SeatType }, optional: false, nullable: false
      # Whether the member is the workspace owner.
      field :is_owner, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the member's account is locked in this workspace.
      field :is_locked, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
