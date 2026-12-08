# frozen_string_literal: true

module Elevenlabs
  module Types
    class FinalMulti < ::Elevenlabs::Internal::Types::Model
      # Marks the end of the closing flush sequence.
      field :is_final, -> { ::Elevenlabs::Types::FinalMultiIsFinal }, optional: false, nullable: false
      # Identifies which context this response belongs to. Only set on the multi-context endpoint; omitted (None) on the single-context endpoint.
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
