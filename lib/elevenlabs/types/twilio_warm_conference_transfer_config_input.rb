# frozen_string_literal: true

module Elevenlabs
  module Types
    class TwilioWarmConferenceTransferConfigInput < ::Elevenlabs::Internal::Types::Model
      field :transfer_destination, -> { ::Elevenlabs::Types::TwilioWarmConferenceTransferConfigInputTransferDestination }, optional: false, nullable: false
      # DTMF digits to send after the call connects (e.g. 'ww1234' for an extension). Static or a dynamic variable reference. Use 'w' for a 0.5s pause.
      field :post_dial_digits, -> { ::Elevenlabs::Types::TwilioWarmConferenceTransferConfigInputPostDialDigits }, optional: true, nullable: true
      field :type, -> { ::Elevenlabs::Types::TwilioWarmConferenceTransferConfigInputType }, optional: true, nullable: false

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
