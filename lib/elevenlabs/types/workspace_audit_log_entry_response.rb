# frozen_string_literal: true

module Elevenlabs
  module Types
    # Audit log entry with Firestore document ID for API responses.
    class WorkspaceAuditLogEntryResponse < ::Elevenlabs::Internal::Types::Model
      # Event metadata
      field :metadata, -> { Object }, optional: true, nullable: false
      # Event time in milliseconds since epoch
      field :time, -> { Integer }, optional: true, nullable: false
      # Activity ID
      field :activity_id, -> { ::Elevenlabs::Types::WorkspaceAuditLogEntryResponseActivityID }, optional: false, nullable: false
      # Activity name
      field :activity_name, -> { String }, optional: false, nullable: false
      # Event category
      field :category_name, -> { String }, optional: true, nullable: false
      # Category UID for IAM
      field :category_uid, -> { Integer }, optional: true, nullable: false
      # Event class name
      field :class_name, -> { String }, optional: true, nullable: false
      # Event class UID
      field :class_uid, -> { Integer }, optional: true, nullable: false
      # OCSF Severity levels.
      #
      # Spec: https://schema.ocsf.io/1.6.0/objects/severity_id
      field :severity_id, -> { ::Elevenlabs::Types::SeverityID }, optional: true, nullable: false
      # OCSF Status levels.
      #
      # Spec: https://schema.ocsf.io/1.6.0/objects/status_id
      field :status_id, -> { ::Elevenlabs::Types::StatusID }, optional: false, nullable: false
      # OCSF Actor object - describes the entity that performed the action.
      #
      # Spec: https://schema.ocsf.io/1.6.0/objects/actor
      field :actor, -> { ::Elevenlabs::Types::ActorModel }, optional: false, nullable: false
      # Device information
      field :device, -> { ::Elevenlabs::Types::DeviceModel }, optional: true, nullable: true
      # HTTP request details
      field :http_request, -> { ::Elevenlabs::Types::HTTPRequestModel }, optional: true, nullable: true
      # Human-readable event description
      field :message, -> { String }, optional: false, nullable: false
      # Attributes not mapped to OCSF
      field :unmapped, -> { Object }, optional: true, nullable: false
      # Firestore document ID
      field :id, -> { String }, optional: false, nullable: false
      # Event time in human-readable RFC 3339 format, derived from 'time'.
      field :time_dt, -> { String }, optional: true, nullable: false
      # OCSF type_uid is class_uid * 100 + activity_id.
      field :type_uid, -> { Integer }, optional: true, nullable: false
      # OCSF type_name combines class_name and activity_name.
      field :type_name, -> { String }, optional: true, nullable: false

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
