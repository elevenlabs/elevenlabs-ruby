# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Workspaces
      module Types
        class UpdateResellerWorkspaceRequest < ::Elevenlabs::Internal::Types::Model
          # ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          field :workspace_id, -> { String }, optional: false, nullable: false
          # Replaces the workspace's whole metadata map; send `{}` to clear it. Omitted leaves it unchanged.
          field :metadata, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false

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
