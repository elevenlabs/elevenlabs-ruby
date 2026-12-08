# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module Resources
      module Types
        class BodyShareWorkspaceResourceV1WorkspaceResourcesResourceIDSharePost < ::Elevenlabs::Internal::Types::Model
          # The ID of the target resource.
          field :resource_id, -> { String }, optional: false, nullable: false
          # Role to grant to the target: one of 'admin', 'editor', 'commenter', or 'viewer'.
          field :role, -> { ::Elevenlabs::Workspace::Resources::Types::BodyShareWorkspaceResourceV1WorkspaceResourcesResourceIDSharePostRole }, optional: false, nullable: false
          # Resource types that can be shared in the workspace. The name always need to match the collection names
          field :resource_type, -> { ::Elevenlabs::Types::WorkspaceResourceType }, optional: false, nullable: false
          # The email of the user or service account.
          field :user_email, -> { String }, optional: true, nullable: true
          # The ID of the target group. Use 'default' to set the resource's baseline role — every workspace member receives this role unless they hold a higher one through a direct user grant, group membership, or workspace (service account) API key.
          field :group_id, -> { String }, optional: true, nullable: true
          # The ID of the target workspace (service account) API key. This is not the API key string itself that you pass in the header for authentication — it is the key's ID, which workspace admins can find under Developers → Service Accounts.
          field :workspace_api_key_id, -> { String }, optional: true, nullable: true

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
