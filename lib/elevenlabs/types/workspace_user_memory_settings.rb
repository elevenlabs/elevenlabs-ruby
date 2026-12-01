# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkspaceUserMemorySettings < ::Elevenlabs::Internal::Types::Model
      field :retention_days, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(retention_days, 'retention_days', max: 3650)
      end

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
