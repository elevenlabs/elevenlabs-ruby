# frozen_string_literal: true

module Elevenlabs
  module Agents
    module PhoneNumbers
      module Types
        class ListPhoneNumbersRequest < ::Elevenlabs::Internal::Types::Model
          # Filter by telephony provider
          field :provider, -> { ::Elevenlabs::Types::TelephonyProvider }, optional: true, nullable: true

          # Filter by assigned agent ID
          field :agent_id, -> { String }, optional: true, nullable: true

          # Filter by assigned branch ID
          field :branch_id, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end
