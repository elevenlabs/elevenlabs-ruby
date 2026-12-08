# frozen_string_literal: true

module Elevenlabs
  module EnvironmentVariables
    module Types
      class ListEnvironmentVariablesRequest < ::Elevenlabs::Internal::Types::Model
        # Pagination cursor from previous response
        field :cursor, -> { String }, optional: true, nullable: true

        # Number of items to return (1-100)
        field :page_size, -> { Integer }, optional: true, nullable: true

        # Filter by exact label match
        field :label, -> { String }, optional: true, nullable: true

        # Filter to only return variables that have this environment. When specified, the values dict in the response will only contain this environment.
        field :environment, -> { String }, optional: true, nullable: true

        # Filter by variable type
        field :type, -> { ::Elevenlabs::EnvironmentVariables::Types::ListEnvironmentVariablesRequestType }, optional: true, nullable: true
      end
    end
  end
end
