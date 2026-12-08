# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubbingProjectResponse < ::Elevenlabs::Internal::Types::Model
      # Unique identifier of the dubbing project.
      field :project_id, -> { String }, optional: false, nullable: false
      # Lifecycle status of the project: `queued` before the source is picked up, `preparing` while it is transcribed, `ready` once transcription is done and language targets can start, or `failed`. A project is never reported as `processing` — that value belongs to language targets.
      field :status, -> { ::Elevenlabs::Types::DubbingProjectResponseStatus }, optional: false, nullable: false
      # The free-form string you supplied as `reference` when creating the project, or null if you supplied none.
      field :reference, -> { String }, optional: true, nullable: true
      # BCP-47 language tag of the source media (null if auto-detected).
      field :source_language, -> { String }, optional: true, nullable: true
      # Dubbing model every language target of this project is dubbed with. Fixed at create time and not selectable per language.
      field :model_id, -> { String }, optional: true, nullable: true
      # Source media metadata, populated once the source has been fetched and decoded (shortly after create, before the project is `ready`); null until then.
      field :media, -> { ::Elevenlabs::Types::DubbingSourceMediaInfo }, optional: true, nullable: true
      # Identifiers of the language targets under this project. Populated when a single project is fetched, and on create when `target_language` creates one. Always empty in list responses — list the project's language targets instead.
      field :language_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # IDs of the workspace webhooks notified as this project and its languages reach `ready`, `completed`, or `failed`.
      field :webhook_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Monotonic counter incremented whenever the source transcript is edited (segment add/edit/delete).
      field :revision, -> { Integer }, optional: false, nullable: false
      # Why the project failed; null unless `status` is `failed`. Also null for the few projects that failed before failure reporting was introduced.
      field :error, -> { ::Elevenlabs::Types::DubbingErrorResponse }, optional: true, nullable: true
      # Non-fatal conditions raised while preparing the source, empty when there are none. Reflects the latest preparation. Conditions raised while dubbing a particular language are reported on that language instead.
      field :warnings, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VoicesNotPermittedWarning] }, optional: true, nullable: false
      # When the project was created.
      field :created_at, -> { String }, optional: false, nullable: false
      # When the project was last updated.
      field :updated_at, -> { String }, optional: false, nullable: false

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
