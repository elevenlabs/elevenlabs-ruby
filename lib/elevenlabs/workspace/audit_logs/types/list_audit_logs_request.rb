# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module AuditLogs
      module Types
        class ListAuditLogsRequest < ::Elevenlabs::Internal::Types::Model
          # Maximum number of entries per page
          field :limit, -> { Integer }, optional: true, nullable: true

          # Cursor for the next page (from previous response)
          field :cursor, -> { String }, optional: true, nullable: true

          # Only include entries at or after this time (ms since epoch)
          field :time_from_unix_ms, -> { Integer }, optional: true, nullable: true

          # Only include entries at or before this time (ms since epoch)
          field :time_to_unix_ms, -> { Integer }, optional: true, nullable: true

          # Filter by actor user ID
          field :actor_uid, -> { String }, optional: true, nullable: true

          # Filter by OCSF event class name
          field :class_name, -> { ::Elevenlabs::Types::AuditClassName }, optional: true, nullable: true

          # Filter by audit activity name
          field :activity_name, -> { ::Elevenlabs::Types::AuditActivityName }, optional: true, nullable: true
        end
      end
    end
  end
end
