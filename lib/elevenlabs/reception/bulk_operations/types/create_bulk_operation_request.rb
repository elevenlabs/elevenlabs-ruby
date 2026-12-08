# frozen_string_literal: true

module Elevenlabs
  module Reception
    module BulkOperations
      module Types
        class CreateBulkOperationRequest < ::Elevenlabs::Internal::Types::Model
          # Which bulk operation each row runs.
          field :operation, -> { String }, optional: false, nullable: false
          # Client-generated key for this batch. Submitting the same key and rows again returns the batch already started; the same key with other rows gets 400 `idempotency_key_reused`.
          field :idempotency_key, -> { String }, optional: false, nullable: false
          # Every row is checked before any runs: one invalid row refuses the batch with a 400 listing each row's problem.
          field :rows, -> { ::Elevenlabs::Internal::Types::Array[Object] }, optional: false, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_string!(idempotency_key, 'idempotency_key', min_length: 1, max_length: 255)
            ::Elevenlabs::Validator.validate_array!(rows, 'rows', min_items: 1, max_items: 250)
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
  end
end
