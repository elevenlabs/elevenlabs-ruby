# frozen_string_literal: true

module Elevenlabs
  module Reception
    module Billing
      module Types
        class ListInvoicesBillingRequest < ::Elevenlabs::Internal::Types::Model
          # Pagination cursor from previous response
          field :cursor, -> { String }, optional: true, nullable: true

          # Number of invoices per page
          field :page_size, -> { Integer }, optional: true, nullable: true
        end
      end
    end
  end
end
