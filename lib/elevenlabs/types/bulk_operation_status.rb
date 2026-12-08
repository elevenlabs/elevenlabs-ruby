# frozen_string_literal: true

module Elevenlabs
  module Types
    module BulkOperationStatus
      extend ::Elevenlabs::Internal::Types::Enum

      PENDING = :pending
      RUNNING = :running
      COMPLETED = :completed
      COMPLETED_WITH_ERRORS = :completed_with_errors
      FAILED = :failed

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
