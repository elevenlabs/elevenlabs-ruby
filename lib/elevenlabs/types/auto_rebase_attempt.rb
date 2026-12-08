# frozen_string_literal: true

module Elevenlabs
  module Types
    class AutoRebaseAttempt < ::Elevenlabs::Internal::Types::Model
      field :outcome, -> { ::Elevenlabs::Types::AutoRebaseOutcome }, optional: false, nullable: false
      # Unix seconds when the attempt ran
      field :attempted_at, -> { Integer }, optional: false, nullable: false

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
