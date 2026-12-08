# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Team
      module Members
        module Types
          class BodySmbUpdateTeamMemberRole < ::Elevenlabs::Internal::Types::Model
            # User ID of the member to update
            field :user_id, -> { String }, optional: false, nullable: false
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
            # The member's new role.
            field :role, -> { ::Elevenlabs::Reception::Team::Members::Types::BodySmbUpdateTeamMemberRoleRole }, optional: false, nullable: false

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
