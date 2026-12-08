# frozen_string_literal: true

module Elevenlabs
  module Types
    class RenderedUserMemoryEntity < ::Elevenlabs::Internal::Types::Model
      # ID of the entity, to delete it with everything known about it.
      field :id, -> { String }, optional: false, nullable: false
      # e.g. `Piotr N`. The user themselves is `user`.
      field :name, -> { String }, optional: false, nullable: false
      # e.g. `person`, `company`, `dog`.
      field :type, -> { String }, optional: false, nullable: false
      # Whether this is the user themselves.
      field :is_user, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # How the user relates to it, e.g. `colleague`.
      field :relations, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::RenderedUserMemoryFact] }, optional: false, nullable: false
      # What holds about it until something replaces it.
      field :facts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::RenderedUserMemoryFact] }, optional: false, nullable: false
      # Things that happened once.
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
