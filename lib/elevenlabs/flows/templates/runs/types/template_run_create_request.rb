# frozen_string_literal: true

module Elevenlabs
  module Flows
    module Templates
      module Runs
        module Types
          # Request body of ``POST /v1/flows/templates/{template_id}/runs``.
          class TemplateRunCreateRequest < ::Elevenlabs::Internal::Types::Model
            # The ID of the template, as shown in the ElevenLabs app or by `GET /v1/flows/templates`.
            field :template_id, -> { String }, optional: false, nullable: false
            # Input values keyed by input port id. Every input port of the version being run must be given; a missing or unknown id is rejected. Pass `{}` for a template with no inputs.
            field :inputs, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::TemplateRunInput] }, optional: false, nullable: false
            # The template snapshot to run. Pass a specific version id to pin that snapshot, or `latest` (the default when omitted) to run the template's most recently published version. Only published versions can be pinned, except by the template's owner, who may also pin an unpublished saved snapshot to try it out before publishing. The live draft is never run through this API.
            field :version_id, -> { String }, optional: true, nullable: true
            # Include to send the run's result to the workspace's configured flows webhooks once the run's `status` reaches `completed` or `failed`. One event for the whole run: the `flows_template_run` event's `data` matches the terminal response of `GET /v1/flows/templates/{template_id}/runs/{run_id}`.
            field :webhook, -> { ::Elevenlabs::Types::WebhookTarget }, optional: true, nullable: false

            def validate!
              ::Elevenlabs::Validator.validate_string!(version_id, 'version_id', min_length: 1)
            end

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
    end
  end
end
