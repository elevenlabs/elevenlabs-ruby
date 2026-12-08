# frozen_string_literal: true

module Elevenlabs
  module Types
    # Appointments with the booking channel, internal notes and intake answers.
    class OwnerGetClientAppointmentsParams < ::Elevenlabs::Internal::Types::Model
      field :include_cancelled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :smb_tool_type, -> { ::Elevenlabs::Types::OwnerGetClientAppointmentsParamsSmbToolType }, optional: true, nullable: false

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
