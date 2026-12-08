# frozen_string_literal: true

module Elevenlabs
  module Types
    # Look up an appointment by the booking confirmation number the caller quotes.
    #
    # The confirmation number is the 8-character code shown on the booking
    # confirmation page after a ``#``. Callers may read it back with or
    # without the leading ``#`` and with varied spacing; the tool normalizes
    # the input and does a prefix match on the stored calendar item id.
    class GetAppointmentByConfirmationNumberParams < ::Elevenlabs::Internal::Types::Model
      field :smb_tool_type, -> { ::Elevenlabs::Types::GetAppointmentByConfirmationNumberParamsSmbToolType }, optional: true, nullable: false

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
