# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkspaceGroupByNameResponseModel < ::Elevenlabs::Internal::Types::Model
      # The name of the workspace group.
      field :name, -> { String }, optional: false, nullable: false
      # The ID of the workspace group.
      field :id, -> { String }, optional: false, nullable: false
      # The emails of the members of the workspace group.
      field :members_emails, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false

      def self.load(str)
        coerce(::JSON.parse(str, symbolize_names: true))
      end

      def self.dump(value)
        coerced = coerce(value)
        ::JSON.generate(coerced.nil? || !coerced.respond_to?(:to_h) ? coerced : coerced.to_h)
      end
    end
  end
end
