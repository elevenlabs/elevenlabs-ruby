# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module Invites
      module Types
        class BodyDeleteExistingInvitationV1WorkspaceInvitesDelete < ::Elevenlabs::Internal::Types::Model
          # The email of the customer
          field :email, -> { String }, optional: false, nullable: false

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
