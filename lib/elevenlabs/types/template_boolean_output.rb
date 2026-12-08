# frozen_string_literal: true

module Elevenlabs
  module Types
    # A `boolean` output, delivered as `content` once completed.
    class TemplateBooleanOutput < ::Elevenlabs::Internal::Types::Model
      # The id of the generation behind this output. Pass it as a `generation` reference to use the output as an input elsewhere.
      field :id, -> { String }, optional: false, nullable: false
      # Where a run, or one of its outputs, is in its lifecycle. The run's is rolled
      # up from its outputs' (``aggregate_output_statuses``). A class rather than a
      # ``Literal`` so it publishes as one named enum instead of being inlined into
      # every kind.
      field :status, -> { ::Elevenlabs::Types::TemplateRunStatus }, optional: false, nullable: false
      # The category of failure. Present only when `status` is `failed`.
      field :failure_reason, -> { ::Elevenlabs::Types::TemplateBooleanOutputFailureReason }, optional: true, nullable: true
      # A human-readable description of the failure. Present only when `status` is `failed`. Failed generations are not charged.
      field :error_message, -> { String }, optional: true, nullable: true
      # The kind of output: the `type` of the port's `content_schema`.
      field :type, -> { ::Elevenlabs::Types::TemplateBooleanOutputType }, optional: false, nullable: false
      # The generated boolean. Present only when `status` is `completed`. Reserved: no template produces this kind of output yet; it is published so that templates which do can be run with the same client.
      field :content, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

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
