# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateTeamInviteRequest < ::Elevenlabs::Internal::Types::Model
      # The email address to invite.
      field :email, -> { String }, optional: false, nullable: false
      # The role the invitee joins with: 'workspace_admin' or 'workspace_member'.
      field :role, -> { ::Elevenlabs::Types::CreateTeamInviteRequestRole }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(email, 'email', min_length: 1, max_length: 254)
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
