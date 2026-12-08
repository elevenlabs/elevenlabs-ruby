# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionResellerWorkspaceTeamResponse < ::Elevenlabs::Internal::Types::Model
      field :members, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionTeamMemberResponse] }, optional: false, nullable: false
      field :invites, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionTeamInviteResponse] }, optional: false, nullable: false
      field :max_team_members, -> { Integer }, optional: false, nullable: false
      # Members plus pending invites, as the invite check counts them.
      field :seats_used, -> { Integer }, optional: false, nullable: false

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
