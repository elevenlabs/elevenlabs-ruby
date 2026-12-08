# frozen_string_literal: true

module Elevenlabs
  module Types
    class DubbingErrorResponse < ::Elevenlabs::Internal::Types::Model
      # Stable identifier for the failure, safe to branch on. New codes are added over time, so we recommend treating an unrecognized value as `internal_error`.
      field :code, -> { String }, optional: false, nullable: false
      # Human-readable description of the failure, for display. The wording may change at any time, so we recommend branching on `code` instead.
      field :message, -> { String }, optional: false, nullable: false
      # Whether resubmitting the same input could succeed. A value of false means the failure describes the input or the account, so an identical retry will fail the same way.
      field :retryable, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
