# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module Members
      module Types
        class UpdateMemberRequest < ::Elevenlabs::Internal::Types::Model
          # Email of the target user.
          field :email, -> { String }, optional: false, nullable: false
          # Whether to lock or unlock the user account.
          field :is_locked, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
          # The workspace role of the user. This is deprecated, use `workspace_seat_type` instead.
          field :workspace_role, -> { ::Elevenlabs::Types::SeatType }, optional: true, nullable: false
          # The workspace seat type
          field :workspace_seat_type, -> { ::Elevenlabs::Types::SeatType }, optional: true, nullable: false
          # When unlocking a user whose original seat type has no seats available but a basic seat is available, downgrade the user to a basic seat instead of failing.
          field :allow_downgrade_to_basic_seat, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
