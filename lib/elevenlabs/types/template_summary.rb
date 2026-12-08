# frozen_string_literal: true

module Elevenlabs
  module Types
    # A template the caller can run, and its runnable versions.
    class TemplateSummary < ::Elevenlabs::Internal::Types::Model
      # Pass as `template_id` on `POST /v1/flows/templates/{template_id}/runs`.
      field :id, -> { String }, optional: false, nullable: false
      # The template's name.
      field :name, -> { String }, optional: false, nullable: false
      # The template's description, if it has one.
      field :description, -> { String }, optional: true, nullable: true
      # The published versions this caller can run, newest first. A version whose graph uses a model that is not available to you through the API is left out, as is one whose stored snapshot is gone; either way the list can be empty while the template still has versions the ElevenLabs app can run.
      field :versions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TemplateVersion] }, optional: false, nullable: false
      # Whether this template has further published versions beyond the `versions_per_template` returned here. Fetch `GET /v1/flows/templates/{template_id}` with a larger `versions_per_template` to see more of them.
      field :has_more_versions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
