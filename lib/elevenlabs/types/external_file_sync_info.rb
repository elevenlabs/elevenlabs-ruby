# frozen_string_literal: true

module Elevenlabs
  module Types
    # Tracks the link back to the original file in an external source.
    class ExternalFileSyncInfo < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::ExternalSyncProvider }, optional: false, nullable: false
      # Entity ID in the external system
      field :source_entity_id, -> { String }, optional: false, nullable: false
      # Integration connection instance ID
      field :integration_connection_id, -> { String }, optional: false, nullable: false
      # Folder ID in the external system this file was synced from
      field :source_parent_entity_id, -> { String }, optional: false, nullable: false
      # Original MIME type in the external system
      field :source_mime_type, -> { String }, optional: false, nullable: false
      # Last modified time from the external system
      field :source_modified_time, -> { String }, optional: false, nullable: false
      # KB folder ID of the sync root, used to query all entities under a sync tree
      field :root_folder_id, -> { String }, optional: true, nullable: true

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
