# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tests
      module Invocations
        module Types
          class ListInvocationsRequest < ::Elevenlabs::Internal::Types::Model
            # Filter by agent ID
            field :agent_id, -> { String }, optional: true, nullable: true

            # Filter by branch ID
            field :branch_id, -> { String }, optional: true, nullable: true

            # Filter by test run creator user ID
            field :created_by_user_id, -> { String }, optional: true, nullable: true

            # Filter to invocations that include a run of this test id
            field :test_id, -> { String }, optional: true, nullable: true

            # Inclusive lower bound on created_at, in unix seconds
            field :start_time, -> { Integer }, optional: true, nullable: true

            # Inclusive upper bound on created_at, in unix seconds
            field :end_time, -> { Integer }, optional: true, nullable: true

            # Filter by the agent version the tests ran against
            field :version_id, -> { String }, optional: true, nullable: true

            # How many Tests to return at maximum. Can not exceed 100, defaults to 30.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Search query to filter tests and folders by name.
            field :search, -> { String }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end
