# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tools
      module Executions
        module Types
          class GetExecutionsRequest < ::Elevenlabs::Internal::Types::Model
            # ID of the requested tool.
            field :tool_id, -> { String }, optional: false, nullable: false

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true

            # How many documents to return at maximum. Can not exceed 100, defaults to 30.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Filter by error status. If not provided, returns all executions.
            field :is_error, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

            # Filter by agent ID.
            field :agent_id, -> { String }, optional: true, nullable: true

            # Filter by agent branch ID.
            field :branch_id, -> { String }, optional: true, nullable: true

            # Filter executions from this Unix timestamp (inclusive).
            field :start_time, -> { Float }, optional: true, nullable: true

            # Filter executions until this Unix timestamp (inclusive).
            field :end_time, -> { Float }, optional: true, nullable: true
          end
        end
      end
    end
  end
end
