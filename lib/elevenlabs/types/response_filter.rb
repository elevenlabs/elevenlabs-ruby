# frozen_string_literal: true

module Elevenlabs
  module Types
    # Configuration for filtering tool responses before they are visible to the agent.
    class ResponseFilter < ::Elevenlabs::Internal::Types::Model
      # Controls how tool responses are filtered before being visible to the agent.
      field :mode, -> { ::Elevenlabs::Types::ResponseFilterMode }, optional: true, nullable: false
      # Dot notation paths to include when mode is 'allow' (e.g., ['ticket.id', 'ticket.status']).
      field :filters, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Content type for response filtering. Only 'application/json' responses are filtered.
      field :content_type, -> { ::Elevenlabs::Types::ResponseFilterContentType }, optional: true, nullable: false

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
