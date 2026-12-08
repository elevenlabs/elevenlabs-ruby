# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetVoicesV2Response < ::Elevenlabs::Internal::Types::Model
      # The list of voices matching the query.
      field :voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::Voice] }, optional: false, nullable: false
      # Indicates whether there are more voices available in subsequent pages. Use this flag (and next_page_token) for reliable pagination instead of relying on total_count.
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The total count of voices matching the query. This value is a live snapshot that reflects the current state of the database and may change between requests as users create, modify, or delete voices. For reliable pagination, use the has_more flag instead of relying on this value. Only request this field when you actually need the total count (e.g., for display purposes), as calculating it incurs a performance cost.
      field :total_count, -> { Integer }, optional: false, nullable: false
      # Token to retrieve the next page of results. Pass this value to the next request to continue pagination. Null if there are no more results.
      field :next_page_token, -> { String }, optional: true, nullable: true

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
