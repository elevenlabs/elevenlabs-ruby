# frozen_string_literal: true

module Elevenlabs
  module Types
    class CallView < ::Elevenlabs::Internal::Types::Model
      field :intent_id, -> { String }, optional: false, nullable: false
      field :lead_id, -> { String }, optional: false, nullable: false
      field :intent_type, -> { ::Elevenlabs::Types::CampaignConversationType }, optional: false, nullable: false
      # `1` for the first call and `+1` per retry of it; unset for callbacks, redirects and their retries.
      field :cold_attempt, -> { Integer }, optional: false, nullable: true
      field :status, -> { ::Elevenlabs::Types::CallStatus }, optional: false, nullable: false
      field :phone_number, -> { String }, optional: false, nullable: false
      # When the call is due to be placed.
      field :scheduled_time_unix, -> { Integer }, optional: false, nullable: false
      field :conversation_id, -> { String }, optional: false, nullable: true
      # The call's final dialing status, set once it ends.
      field :outcome, -> { ::Elevenlabs::Types::BatchCallRecipientStatus }, optional: false, nullable: false
      # How the call ended.
      field :call_result, -> { ::Elevenlabs::Types::CallResult }, optional: false, nullable: false
      # When the call ended.
      field :outcome_at_unix, -> { Integer }, optional: false, nullable: true
      # What the campaign did after the call, such as queue a retry or a callback, or finish the lead.
      field :decision_disposition, -> { ::Elevenlabs::Types::DecisionDisposition }, optional: false, nullable: true
      # Data collection results this call copied into the lead's dynamic variables for later calls, with secrets redacted.
      field :collected_dynamic_variables, -> { Object }, optional: true, nullable: false
      # The message's delivery; set on message campaigns.
      field :delivery, -> { ::Elevenlabs::Types::LeadDeliveryView }, optional: true, nullable: false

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
