# frozen_string_literal: true

module Elevenlabs
  module Types
    # An `image` output, downloaded from `content_url` once completed.
    class TemplateImageOutput < ::Elevenlabs::Internal::Types::Model
      # The id of the generation behind this output. Pass it as a `generation` reference to use the output as an input elsewhere.
      field :id, -> { String }, optional: false, nullable: false
      # Where a run, or one of its outputs, is in its lifecycle. The run's is rolled
      # up from its outputs' (``aggregate_output_statuses``). A class rather than a
      # ``Literal`` so it publishes as one named enum instead of being inlined into
      # every kind.
      field :status, -> { ::Elevenlabs::Types::TemplateRunStatus }, optional: false, nullable: false
      # The category of failure. Present only when `status` is `failed`.
      field :failure_reason, -> { ::Elevenlabs::Types::TemplateImageOutputFailureReason }, optional: true, nullable: true
      # A human-readable description of the failure. Present only when `status` is `failed`. Failed generations are not charged.
      field :error_message, -> { String }, optional: true, nullable: true
      # A signed URL to download the generated media from. Present only when `status` is `completed`. It expires about an hour after this response is returned; fetch the run again for a fresh URL.
      field :content_url, -> { String }, optional: true, nullable: true
      # The MIME type of the generated media. Present only when `status` is `completed`.
      field :content_mime_type, -> { String }, optional: true, nullable: true
      # The kind of output: the `type` of the port's `content_schema`.
      field :type, -> { ::Elevenlabs::Types::TemplateImageOutputType }, optional: false, nullable: false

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
