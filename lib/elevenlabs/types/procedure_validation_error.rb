# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProcedureValidationError < ::Elevenlabs::Internal::Types::Model
      # JSON path to the error, e.g. 'trigger', 'steps[0].instruction'
      field :path, -> { String }, optional: false, nullable: false
      # Human-readable error message
      field :message, -> { String }, optional: false, nullable: false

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
