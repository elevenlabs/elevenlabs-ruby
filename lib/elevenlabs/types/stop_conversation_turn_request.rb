# frozen_string_literal: true

module Elevenlabs
  module Types
    class StopConversationTurnRequest < ::Elevenlabs::Internal::Types::Model
      field :turn_id, -> { String }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(turn_id, 'turn_id', max_length: 20, pattern: /^[1-9][0-9]*$/)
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
