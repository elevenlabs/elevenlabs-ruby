# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Products
      module Stock
        module Types
          class ReceptionAdjustProductStockRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the product. Returned when you create one; list them with `GET /v1/reception/products`.
            field :product_id, -> { String }, optional: false, nullable: false
            # The customer workspace a reseller's API key acts on.
            field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
            # Location whose count changes.
            field :location_id, -> { String }, optional: false, nullable: false
            # Signed change to apply to on-hand. Prefer this over an absolute write whenever the intent is 'a few more/fewer'.
            field :delta, -> { Integer }, optional: false, nullable: false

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
