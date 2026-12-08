# frozen_string_literal: true

module Elevenlabs
  module Types
    class BulkOperationResponse < ::Elevenlabs::Internal::Types::Model
      field :batch_id, -> { String }, optional: false, nullable: false
      field :operation, -> { String }, optional: false, nullable: false
      field :status, -> { ::Elevenlabs::Types::BulkOperationStatus }, optional: false, nullable: false
      # Why the whole batch failed, if it did.
      field :error, -> { ::Elevenlabs::Types::BulkOperationError }, optional: true, nullable: false
      field :counts, -> { ::Elevenlabs::Types::BulkOperationCounts }, optional: false, nullable: false
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      field :updated_at_unix, -> { Integer }, optional: false, nullable: false
      field :completed_at_unix, -> { Integer }, optional: true, nullable: true
      field :rows, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::BulkOperationRowResponse] }, optional: false, nullable: false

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
