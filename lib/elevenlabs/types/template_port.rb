# frozen_string_literal: true

module Elevenlabs
  module Types
    # One input or output port of a published template version.
    class TemplatePort < ::Elevenlabs::Internal::Types::Model
      # The port id. Input ids are the keys of the `inputs` map on `POST /v1/flows/templates/{template_id}/runs`; output ids are the keys of the `outputs` map on the run response.
      field :id, -> { String }, optional: false, nullable: false
      field :content_schema, -> { ::Elevenlabs::Types::ContentSchema }, optional: false, nullable: false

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
