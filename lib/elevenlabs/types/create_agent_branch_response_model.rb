# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateAgentBranchResponseModel < ::Elevenlabs::Internal::Types::Model
      # ID of the created branch
      field :created_branch_id, -> { String }, optional: false, nullable: false
      # ID of the first version on the created branch
      field :created_version_id, -> { String }, optional: false, nullable: false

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
