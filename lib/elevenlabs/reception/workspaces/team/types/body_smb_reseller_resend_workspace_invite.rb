# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Team
        module Types
          class BodySmbResellerResendWorkspaceInvite < ::Elevenlabs::Internal::Types::Model
            # ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
            field :workspace_id, -> { String }, optional: false, nullable: false
            # Email address the invite was sent to.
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
end
