# frozen_string_literal: true

module Elevenlabs
  module Types
    # A question the receptionist asks before booking or ordering this item.
    class ReceptionIntakeQuestion < ::Elevenlabs::Internal::Types::Model
      # Stable identifier referenced by stored answers. Survives label edits so history stays attributable to the right question.
      field :id, -> { String }, optional: true, nullable: false
      field :label, -> { String }, optional: false, nullable: false
      # Answer shape for a per-item intake question.
      field :kind, -> { ::Elevenlabs::Types::IntakeQuestionKind }, optional: true, nullable: false
      # Allowed answers for `kind='choice'`. Must be empty for the other kinds.
      field :options, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Enforced on the booking page. On calls the receptionist asks, but still books if the caller won't answer.
      field :required, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Retired questions are deactivated rather than deleted, so answers already stored against them keep resolving.
      field :is_active, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(options, 'options', max_items: 20)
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
