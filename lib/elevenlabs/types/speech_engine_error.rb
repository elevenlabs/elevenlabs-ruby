# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeechEngineError < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::SpeechEngineErrorType }, optional: false, nullable: false
      # Human-readable description of the error.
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
