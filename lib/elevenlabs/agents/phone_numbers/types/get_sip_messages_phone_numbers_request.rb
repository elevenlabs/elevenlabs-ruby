# frozen_string_literal: true

module Elevenlabs
  module Agents
    module PhoneNumbers
      module Types
        class GetSipMessagesPhoneNumbersRequest < ::Elevenlabs::Internal::Types::Model
          # The phone number ID. This is returned when a phone number is imported.
          field :phone_number_id, -> { String }, optional: false, nullable: false

          field :page_size, -> { Integer }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end
