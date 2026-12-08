# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResourceAccessInfo < ::Elevenlabs::Internal::Types::Model
      # Whether the user making the request is the creator of the agent
      field :is_creator, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Name of the agent's creator
      field :creator_name, -> { String }, optional: false, nullable: false
      # Email of the agent's creator
      field :creator_email, -> { String }, optional: false, nullable: false
      # The role of the user making the request
      field :role, -> { ::Elevenlabs::Types::ResourceAccessInfoRole }, optional: false, nullable: false
      # The access level for anonymous users. If None, the resource is not shared publicly.
      field :anonymous_access_level_override, -> { ::Elevenlabs::Types::ResourceAccessInfoAnonymousAccessLevelOverride }, optional: true, nullable: true
      # Why the requesting user has access to this resource. 'creator' = caller is the owner. 'explicit' = caller (or one of their workspace groups) is listed in role_to_group_ids beyond the workspace-wide everyone group. 'workspace_default' = the workspace-wide everyone group is listed in role_to_group_ids (every non-anon workspace member, including admins, sees this resource). 'workspace_admin' = caller is a workspace admin and the admin seat is the *only* path to access; reserved for docs nobody else can see. Lets the UI disclose why an admin-bypass viewer sees a doc that wasn't explicitly shared with them.
      field :access_source, -> { ::Elevenlabs::Types::ResourceAccessInfoAccessSource }, optional: true, nullable: true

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
