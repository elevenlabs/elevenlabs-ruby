# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Secrets
      module Types
        class ListSecretsRequest < ::Elevenlabs::Internal::Types::Model
          # How many documents to return at maximum. Can not exceed 100. If not provided, returns all secrets.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Maximum number of dependent resources (tools, agents, phone numbers) to return per secret. Can not exceed 100.
          field :dependency_limit, -> { Integer }, optional: true, nullable: true

          # If specified, returns only secrets whose names start with this string.
          field :search, -> { String }, optional: true, nullable: true

          # Whether to return the resources that use each secret. If false, used_by is empty and the list returns much faster for workspaces with many secrets.
          field :include_dependencies, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

          # Used for fetching next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true
        end
      end
    end
  end
end
