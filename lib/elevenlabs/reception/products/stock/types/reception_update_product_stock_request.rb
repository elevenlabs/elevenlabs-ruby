# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Products
      module Stock
        module Types
          class ReceptionUpdateProductStockRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the product. Returned when you create one; list them with `GET /v1/reception/products`.
            field :product_id, -> { String }, optional: false, nullable: false
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
            # Location whose count is set.
            field :location_id, -> { String }, optional: false, nullable: false
            # The new on-hand quantity.
            field :on_hand, -> { Integer }, optional: false, nullable: false
            # On-hand value the caller last saw. The write is rejected with a 409 if it no longer matches, so a sale made while the caller was editing is never overwritten.
            field :expected_on_hand, -> { Integer }, optional: false, nullable: false

            def validate!
              ::Elevenlabs::Validator.validate_integer!(on_hand, 'on_hand', min: 0)
              ::Elevenlabs::Validator.validate_integer!(expected_on_hand, 'expected_on_hand', min: 0)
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
end
