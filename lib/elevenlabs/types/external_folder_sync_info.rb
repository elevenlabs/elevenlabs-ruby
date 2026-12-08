# frozen_string_literal: true

module Elevenlabs
  module Types
    # Metadata for a KB folder that mirrors an external source folder.
    class ExternalFolderSyncInfo < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::ExternalSyncProvider }, optional: false, nullable: false
      # Entity ID in the external system
      field :source_entity_id, -> { String }, optional: false, nullable: false
      # Integration connection instance ID
      field :integration_connection_id, -> { String }, optional: false, nullable: false
      # KB folder ID of the sync root. None means this folder is the root.
      field :root_folder_id, -> { String }, optional: true, nullable: true
      # Opaque cursor for incremental sync, interpreted by the provider
      field :sync_cursor, -> { String }, optional: true, nullable: true
      # Unix timestamp of last completed sync
      field :last_sync_at, -> { Integer }, optional: true, nullable: true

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
