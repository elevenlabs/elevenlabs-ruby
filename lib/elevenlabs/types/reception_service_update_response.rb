# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionServiceUpdateResponse < ::Elevenlabs::Internal::Types::Model
      # The updated service, or null when the update was held back because it reprices existing bookings.
      field :service, -> { ::Elevenlabs::Types::ReceptionService }, optional: true, nullable: false
      # True when the update changes the price of upcoming bookings and was not saved; send it again to the confirm-update endpoint to apply it.
      field :has_affected_events, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
