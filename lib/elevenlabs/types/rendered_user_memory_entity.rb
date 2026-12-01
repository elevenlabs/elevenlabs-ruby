# frozen_string_literal: true

module Elevenlabs
  module Types
    class RenderedUserMemoryEntity < ::Elevenlabs::Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :type, -> { String }, optional: false, nullable: false
      field :is_user, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      field :relations, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::RenderedUserMemoryFact] }, optional: false, nullable: false
      field :facts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::RenderedUserMemoryFact] }, optional: false, nullable: false
      field :events, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::RenderedUserMemoryFact] }, optional: false, nullable: false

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
