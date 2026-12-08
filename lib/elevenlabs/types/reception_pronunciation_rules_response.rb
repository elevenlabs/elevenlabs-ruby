# frozen_string_literal: true

module Elevenlabs
  module Types
    # The workspace's pronunciation rules, shared by every receptionist and the assistant.
    class ReceptionPronunciationRulesResponse < ::Elevenlabs::Internal::Types::Model
      # The full list of pronunciation rules; sending it replaces the stored list.
      field :rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionPronunciationRule] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(rules, 'rules', max_items: 100)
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
