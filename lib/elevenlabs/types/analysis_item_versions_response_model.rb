# frozen_string_literal: true

module Elevenlabs
  module Types
    # Published versions, newest first; current_version_id is the main that unpinned refs resolve to.
    class AnalysisItemVersionsResponseModel < ::Elevenlabs::Internal::Types::Model
      field :versions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AnalysisItemVersionResponseModel] }, optional: false, nullable: false
      field :current_version_id, -> { String }, optional: false, nullable: false
      field :next_cursor, -> { String }, optional: true, nullable: true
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
