# frozen_string_literal: true

module Elevenlabs
  module Types
    # A template run and its outputs. Every output exists from the moment the
    # run is created and reports its own `status`; the run's `status` rolls them
    # up, and the run is finished once it is `completed` or `failed`.
    class TemplateRunResponse < ::Elevenlabs::Internal::Types::Model
      # The unique identifier of the run.
      field :id, -> { String }, optional: false, nullable: false
      # The template this run executed, so a webhook consumer running several templates can tell their runs apart without keeping a run-to-template map.
      field :template_id, -> { String }, optional: false, nullable: false
      # The template version this run executed. Resolved when the run is created, so a run started with `latest` records the concrete version it ran.
      field :version_id, -> { String }, optional: false, nullable: false
      # Where a run, or one of its outputs, is in its lifecycle. The run's is rolled
      # up from its outputs' (``aggregate_output_statuses``). A class rather than a
      # ``Literal`` so it publishes as one named enum instead of being inlined into
      # every kind.
      field :status, -> { ::Elevenlabs::Types::TemplateRunStatus }, optional: false, nullable: false
      # The run's outputs, keyed by output port id. Each is a `TemplateOutput` discriminated on `type`, the `type` of its port's `content_schema`.
      field :outputs, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::TemplateOutput] }, optional: false, nullable: false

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
