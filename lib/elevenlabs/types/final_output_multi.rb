# frozen_string_literal: true

module Elevenlabs
  module Types
    class FinalOutputMulti < ::Elevenlabs::Internal::Types::Model
      # Indicates the generation is complete. When true, audio is null.
      field :is_final, -> { ::Elevenlabs::Types::FinalOutputMultiIsFinal }, optional: true, nullable: false
      field :context_id, -> { String }, optional: true, nullable: false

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
