# frozen_string_literal: true

module Elevenlabs
  module Types
    class ChunkingOverride < ::Elevenlabs::Internal::Types::Model
      # Maximum chunk size in tokens. Null uses the inherited value.
      field :max_chunk_size, -> { Integer }, optional: false, nullable: true
      # Chunk overlap as a percentage of the chunk size. Null uses the inherited value.
      field :overlap_percentage, -> { Integer }, optional: false, nullable: true
      # Custom text separators used when splitting. Null uses the inherited value.
      field :custom_separators, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: true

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
