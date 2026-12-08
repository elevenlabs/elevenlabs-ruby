# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResourceMetadataResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the resource.
      field :resource_id, -> { String }, optional: false, nullable: false
      # The name of the resource, if available.
      field :resource_name, -> { String }, optional: false, nullable: true
      # Resource types that can be shared in the workspace. The name always need to match the collection names
      field :resource_type, -> { ::Elevenlabs::Types::WorkspaceResourceType }, optional: false, nullable: false
      # The ID of the user who created the resource.
      field :creator_user_id, -> { String }, optional: false, nullable: true
      # The access level for anonymous users. If None, the resource is not shared publicly.
      field :anonymous_access_level_override, -> { ::Elevenlabs::Types::ResourceMetadataResponseModelAnonymousAccessLevelOverride }, optional: false, nullable: true
      # A mapping of grant slots to group IDs. Keys are the preset access roles plus workspace custom-role ids ('role_...'). When the resource is shared with a user, the group id is the user's id.
      field :role_to_group_ids, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Internal::Types::Array[String]] }, optional: false, nullable: false
      # List of options for sharing the resource further in the workspace. These are users who don't have access to the resource yet.
      field :share_options, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ShareOptionResponseModel] }, optional: false, nullable: false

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
