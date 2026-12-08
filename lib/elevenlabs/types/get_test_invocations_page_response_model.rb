# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetTestInvocationsPageResponseModel < ::Elevenlabs::Internal::Types::Model
      field :meta, -> { ::Elevenlabs::Types::ListResponseMeta }, optional: true, nullable: false
      field :results, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TestInvocationSummaryResponseModel] }, optional: false, nullable: false
      # Cursor for the next page of results
      field :next_cursor, -> { String }, optional: true, nullable: true
      # Whether there are more results available
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
