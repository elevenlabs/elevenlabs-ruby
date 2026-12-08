# frozen_string_literal: true

module Elevenlabs
  module Types
    # Only ``group_id`` is acted on; ``workflow_name`` and ``metadata`` are kept so the echoed session matches the request.
    class OpenAiTracingConfiguration < ::Elevenlabs::Internal::Types::Model
      # Adds conversation to the group (case-insensitive, up to 64 chars).
      field :group_id, -> { String }, optional: true, nullable: true
      field :workflow_name, -> { String }, optional: true, nullable: true
      field :metadata, -> { Object }, optional: true, nullable: true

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
