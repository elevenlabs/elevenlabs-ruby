# frozen_string_literal: true

module Elevenlabs
  module Types
    class UpdateWorkspaceGroupUsageLimitResponseModel < ::Elevenlabs::Internal::Types::Model
      # The status of the workspace group usage limit update request. If the request was successful, the status will be 'ok'. Otherwise an error message with status 500 will be returned.
      field :status, -> { String }, optional: false, nullable: false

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
