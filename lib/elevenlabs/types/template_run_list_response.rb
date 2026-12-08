# frozen_string_literal: true

module Elevenlabs
  module Types
    # One page of the caller's public-API template runs, newest first.
    class TemplateRunListResponse < ::Elevenlabs::Internal::Types::Model
      # The runs on this page, newest first. Each item has the same shape as `GET /v1/flows/templates/{template_id}/runs/{run_id}`.
      field :runs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TemplateRunResponse] }, optional: false, nullable: false
      # Pass as `cursor` to fetch the next page. `null` when there is no further page.
      field :next_cursor, -> { String }, optional: false, nullable: true
      # Whether more runs exist beyond this page.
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
