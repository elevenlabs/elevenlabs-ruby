# frozen_string_literal: true

module Elevenlabs
  module Types
    # A `client_tool_result` whose `type` is required, so that it can share `input` with other items.
    class ClientToolResultItem < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::ClientToolResultItemType }, optional: false, nullable: false
      # ID of the tool call this result corresponds to.
      field :tool_call_id, -> { String }, optional: false, nullable: false
      field :result, -> { String }, optional: false, nullable: false
      field :is_error, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Optional category for the failure reason. When set, `is_error` is treated as true. `user_rejected` is special-cased to mark the tool as not having been called.
      field :error_type, -> { ::Elevenlabs::Types::ClientToolResultItemErrorType }, optional: true, nullable: true
      # Files that the tool returned, such as images, up to 5. The agent sees them with the tool result. They do not count toward the input size limit.
      field :files, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::FileContentPart] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(files, 'files', max_items: 5)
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
