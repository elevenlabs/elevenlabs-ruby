# frozen_string_literal: true

module Elevenlabs
  module Types
    class ListProceduresResponseModel < ::Elevenlabs::Internal::Types::Model
      # Procedures on the branch with their draft-aware metadata.
      field :procedures, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ProcedureListItemResponseModel] }, optional: false, nullable: false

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
