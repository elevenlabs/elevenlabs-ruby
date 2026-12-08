# frozen_string_literal: true

module Elevenlabs
  module Types
    class AuthSettings < ::Elevenlabs::Internal::Types::Model
      # If set to true, starting a conversation with an agent will require a signed token
      field :enable_auth, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # A list of hosts that are allowed to start conversations with the agent
      field :allowlist, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AllowlistItem] }, optional: true, nullable: false
      # When enabled, connections with no origin header will be rejected. If the allowlist is empty, this option has no effect.
      field :require_origin_header, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # A shareable token that can be used to start a conversation with the agent
      field :shareable_token, -> { String }, optional: true, nullable: true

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
