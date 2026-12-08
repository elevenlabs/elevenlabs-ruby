# frozen_string_literal: true

module Elevenlabs
  module Types
    # An `array` output, delivered as `content` once the list exists: one output
    # per element, each an output in its own right with its own `status`, and
    # the array's `status` the roll-up of theirs. A list can
    # be arbitrarily long, so `content` is its first page; when `has_more` is
    # true, `next_cursor` leads to the rest.
    class TemplateArrayOutput < ::Elevenlabs::Internal::Types::Model
      # The id of the generation behind this output. Pass it as a `generation` reference to use the output as an input elsewhere.
      field :id, -> { String }, optional: false, nullable: false
      # Where a run, or one of its outputs, is in its lifecycle. The run's is rolled
      # up from its outputs' (``aggregate_output_statuses``). A class rather than a
      # ``Literal`` so it publishes as one named enum instead of being inlined into
      # every kind.
      field :status, -> { ::Elevenlabs::Types::TemplateRunStatus }, optional: false, nullable: false
      # The category of failure. Present only when `status` is `failed`.
      field :failure_reason, -> { ::Elevenlabs::Types::TemplateArrayOutputFailureReason }, optional: true, nullable: true
      # A human-readable description of the failure. Present only when `status` is `failed`. Failed generations are not charged.
      field :error_message, -> { String }, optional: true, nullable: true
      # The kind of output: the `type` of the port's `content_schema`.
      field :type, -> { ::Elevenlabs::Types::TemplateArrayOutputType }, optional: false, nullable: false
      # The first elements of the list, in order, each following the shape of the schema's `items`. Present once the list exists, possibly before `status` is `completed`; its length and element ids never change after. When `has_more` is true this is not the whole list. Reserved: no template produces this kind of output yet; it is published so that templates which do can be run with the same client.
      field :content, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TemplateOutput] }, optional: true, nullable: true
      # Pass as `cursor` to a later endpoint to fetch the elements after `content`. `null` when `content` holds the whole list, or before the list exists. Reserved: no template produces this kind of output yet; it is published so that templates which do can be run with the same client.
      field :next_cursor, -> { String }, optional: true, nullable: true
      # Whether the list has elements beyond `content`.
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
