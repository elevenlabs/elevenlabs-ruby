# frozen_string_literal: true

module Elevenlabs
  module Types
    class ClientToolResult < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::ClientToolResultType }, optional: true, nullable: false
      # ID of the tool call this result corresponds to.
      field :tool_call_id, -> { String }, optional: false, nullable: false
      field :result, -> { String }, optional: false, nullable: false
      field :is_error, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Optional category for the failure reason. When set, `is_error` is treated as true. `user_rejected` is special-cased to mark the tool as not having been called.
      field :error_type, -> { ::Elevenlabs::Types::ClientToolResultErrorType }, optional: true, nullable: false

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
