# frozen_string_literal: true

module Elevenlabs
  module Types
    # A published snapshot of a template, and the ports it runs with.
    class TemplateVersion < ::Elevenlabs::Internal::Types::Model
      # Pass as `version_id` on `POST /v1/flows/templates/{template_id}/runs` to pin a run to this snapshot.
      field :version_id, -> { String }, optional: false, nullable: false
      # When this version was published, as a Unix timestamp in seconds.
      field :published_at_unix, -> { Integer }, optional: false, nullable: false
      # Whether this is the version a run gets when `version_id` is omitted or set to `latest`.
      field :is_latest, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The inputs this version accepts, in canvas order. Every input is required on a run.
      field :inputs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TemplatePort] }, optional: false, nullable: false
      # The outputs this version produces, in canvas order.
      field :outputs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TemplatePort] }, optional: false, nullable: false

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
