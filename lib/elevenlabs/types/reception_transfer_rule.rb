# frozen_string_literal: true

module Elevenlabs
  module Types
    # A configured phone number that the agent can transfer calls to.
    class ReceptionTransferRule < ::Elevenlabs::Internal::Types::Model
      field :label, -> { String }, optional: false, nullable: false
      field :phone_number, -> { String }, optional: false, nullable: false
      field :condition, -> { String }, optional: false, nullable: false
      # DTMF digits automatically played after the transfer destination picks up (e.g. '1' to answer a 'press 1 to accept' screen, or 'www1234' to key an extension after a pause). Valid characters are 0-9, *, #, w (0.5s pause) and W (1s pause). Twilio transfers only.
      field :post_dial_digits, -> { String }, optional: true, nullable: true
      # ID of the transfer rule.
      field :id, -> { String }, optional: true, nullable: false
      # Unix timestamp (seconds since epoch)
      field :created_at_unix, -> { Integer }, optional: true, nullable: false
      # When the transfer rule was last edited, as a Unix timestamp in seconds; unset until its first edit.
      field :updated_at_unix, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(post_dial_digits, 'post_dial_digits', min_length: 1, max_length: 50, pattern: /^[0-9*#wW]*$/)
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
