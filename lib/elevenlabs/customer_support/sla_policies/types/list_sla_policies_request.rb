# frozen_string_literal: true

module Elevenlabs
  module CustomerSupport
    module SLAPolicies
      module Types
        class ListSLAPoliciesRequest < ::Elevenlabs::Internal::Types::Model
          # Whether to include archived SLA policies.
          field :include_archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Number of ticket SLA policies to return.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end
