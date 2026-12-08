# frozen_string_literal: true

module Elevenlabs
  module Types
    # How widely a group is shared, besides its owner and workspace admins (who always have access).
    class RealtimeConversationGroupSharingSummary < ::Elevenlabs::Internal::Types::Model
      # Distinct people besides the owner with access, whether shared directly or through a workspace group they belong to.
      field :people_count, -> { Integer }, optional: false, nullable: false
      # Whether every workspace member has access to the group.
      field :shared_with_everyone, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The preset role every workspace member has, when shared with everyone. None for a workspace custom role.
      field :everyone_role, -> { ::Elevenlabs::Types::RealtimeConversationGroupSharingSummaryEveryoneRole }, optional: true, nullable: true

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
