# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetLibraryVoicesResponse < ::Elevenlabs::Internal::Types::Model
      # The list of shared voices
      field :voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::LibraryVoiceResponse] }, optional: false, nullable: false
      # Whether there are more shared voices in subsequent pages.
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The total number of shared voices matching the query.
      field :total_count, -> { Integer }, optional: true, nullable: false
      field :last_sort_id, -> { String }, optional: true, nullable: true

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
