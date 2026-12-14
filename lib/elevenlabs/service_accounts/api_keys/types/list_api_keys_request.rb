# frozen_string_literal: true

module Elevenlabs
  module ServiceAccounts
    module APIKeys
      module Types
        class ListApiKeysRequest < ::Elevenlabs::Internal::Types::Model
          field :service_account_user_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end
