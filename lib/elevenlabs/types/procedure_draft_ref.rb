# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProcedureDraftRef < ::Elevenlabs::Internal::Types::Model
      # Procedure ID
      field :procedure_id, -> { String }, optional: false, nullable: false
      field :version_id, -> { Object }, optional: true, nullable: true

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
