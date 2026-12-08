# frozen_string_literal: true

module Elevenlabs
  module Agents
    module PhoneNumbers
      module Types
        class ListV2PhoneNumbersRequest < ::Elevenlabs::Internal::Types::Model
          # Number of phone numbers per page
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Filter by phone number ID, label, or phone number. A phone number ID must match exactly; label and phone number matching is a case-insensitive substring.
          field :search, -> { String }, optional: true, nullable: true

          # Filter by label. Matching is a case-insensitive substring.
          field :label, -> { String }, optional: true, nullable: true

          # Filter by phone number
          field :phone_number, -> { String }, optional: true, nullable: true

          # Filter by telephony provider
          field :provider, -> { ::Elevenlabs::Types::TelephonyProvider }, optional: true, nullable: true

          # Filter by whether the phone number can place outbound calls
          field :supports_outbound, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Filter by assigned agent ID
          field :agent_id, -> { String }, optional: true, nullable: true

          # Filter by assigned branch ID
          field :branch_id, -> { String }, optional: true, nullable: true

          # The field to sort the results by
          field :sort_by, -> { ::Elevenlabs::Types::PhoneNumberSortBy }, optional: true, nullable: true

          # The direction to sort the results
          field :sort_direction, -> { ::Elevenlabs::Types::SortDirection }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end
