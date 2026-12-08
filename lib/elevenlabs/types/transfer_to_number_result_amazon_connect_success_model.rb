# frozen_string_literal: true

module Elevenlabs
  module Types
    class TransferToNumberResultAmazonConnectSuccessModel < ::Elevenlabs::Internal::Types::Model
      field :result_type, -> { ::Elevenlabs::Types::TransferToNumberResultAmazonConnectSuccessModelResultType }, optional: true, nullable: false
      field :status, -> { ::Elevenlabs::Types::TransferToNumberResultAmazonConnectSuccessModelStatus }, optional: true, nullable: false
      # Why the agent escalated, as sent to Amazon Connect with the Escalate outcome.
      field :reason, -> { String }, optional: true, nullable: true
      # Message spoken to the caller before the session was handed back to Amazon Connect.
      field :client_message, -> { String }, optional: true, nullable: true
      # Set when the agent echoed an invalid option and the only configured one was used.
      field :note, -> { String }, optional: true, nullable: true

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
