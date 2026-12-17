# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubbingLanguageResponse < ::Elevenlabs::Internal::Types::Model
      # Unique identifier of the language target.
      field :language_id, -> { String }, optional: false, nullable: false
      # Identifier of the parent dubbing project.
      field :project_id, -> { String }, optional: false, nullable: false
      # BCP-47 language tag this target is dubbed into.
      field :target_language, -> { String }, optional: false, nullable: false
      # Lifecycle status: `queued` (waiting on the project to be ready, or on a worker), `processing` while it is being dubbed, `completed` once its output is available, `stale` when the transcript changed after the output was produced, or `failed`.
      field :status, -> { ::Elevenlabs::Types::DubbingLanguageResponseStatus }, optional: false, nullable: false
      # Dubbing model this target is dubbed with, inherited from the project and not selectable per language.
      field :model_id, -> { String }, optional: true, nullable: true
      # Voice settings applied to every speaker in this language. Null on V1 models when none were set, where the strength is chosen per language pair.
      field :voice_settings, -> { ::Elevenlabs::Types::DubbingVoiceSettings }, optional: true, nullable: true
      # Signed output URLs; null until the target has produced an output (present once `completed`, and kept while `stale` — compare `output_revision` against `revision` to tell whether the output is up to date).
      field :outputs, -> { ::Elevenlabs::Types::DubbingLanguageOutputs }, optional: true, nullable: true
      # Monotonic counter incremented whenever this target's transcript changes (a source edit affecting it, or an edit to its translation).
      field :revision, -> { Integer }, optional: false, nullable: false
      # The `revision` the current dubbed output was generated from; equal to `revision` when up to date, and lower when `stale`. This is null until a generation has completed.
      field :output_revision, -> { Integer }, optional: true, nullable: true
      # Why this language failed; null unless `status` is `failed`, and also null for the few languages that failed before failure reporting was introduced. A code of `project_failed` means the parent project failed, so read the project for the underlying cause.
      field :error, -> { ::Elevenlabs::Types::DubbingErrorResponse }, optional: true, nullable: false
      # Non-fatal conditions raised while dubbing this language, empty when there are none. Reflects the latest generation. Conditions raised while preparing the source are reported on the project instead.
      field :warnings, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VoicesNotPermittedWarning] }, optional: true, nullable: false
      # When the language target was created.
      field :created_at, -> { String }, optional: false, nullable: false
      # When the language target was last updated.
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
