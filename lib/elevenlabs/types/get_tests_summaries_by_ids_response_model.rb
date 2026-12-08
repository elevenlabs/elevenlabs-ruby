# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetTestsSummariesByIDsResponseModel < ::Elevenlabs::Internal::Types::Model
      # Dictionary mapping test IDs to their summary information
      field :tests, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::UnitTestSummaryResponseModel] }, optional: false, nullable: false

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
