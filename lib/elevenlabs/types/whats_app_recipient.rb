# frozen_string_literal: true

module Elevenlabs
  module Types
    # A WhatsApp user by phone number and/or BSUID; the phone wins where one is needed.
    class WhatsAppRecipient < ::Elevenlabs::Internal::Types::Model
      field :phone, -> { String }, optional: true, nullable: true
      field :bsuid, -> { String }, optional: true, nullable: true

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
