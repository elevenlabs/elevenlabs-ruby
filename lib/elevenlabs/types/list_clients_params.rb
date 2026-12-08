# frozen_string_literal: true

module Elevenlabs
  module Types
    # List clients ordered by most recently updated, with an optional limit.
    class ListClientsParams < ::Elevenlabs::Internal::Types::Model
      field :smb_tool_type, -> { ::Elevenlabs::Types::ListClientsParamsSmbToolType }, optional: true, nullable: false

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
