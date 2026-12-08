# frozen_string_literal: true

module Elevenlabs
  module Types
    class LeadDetailResponse < ::Elevenlabs::Internal::Types::Model
      field :lead_id, -> { String }, optional: false, nullable: false
      # The `id` given to this recipient when the campaign was created.
      field :recipient_id, -> { String }, optional: false, nullable: true
      # The number the lead's next call dials. It changes when the lead moves on to another listed number or the contact asks to be called on a different one.
      field :phone_number, -> { String }, optional: false, nullable: false
      # The lead's listed numbers, in calling order.
      field :phone_numbers, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The position in `phone_numbers` of the number being called.
      field :phone_numbers_index, -> { Integer }, optional: false, nullable: false
      # The timezone the recipient's calling windows are read in; unset when the lead follows the campaign's.
      field :timezone_override, -> { String }, optional: true, nullable: true
      # The contact's identity: the `user_id` submitted in `conversation_initiation_client_data`, else the lead's phone number.
      field :user_id, -> { String }, optional: false, nullable: false
      # Calls placed, counted against the policy's `max_total_calls`.
      field :attempt_count, -> { Integer }, optional: false, nullable: false
      # Failed calls to the current number; resets on a new number.
      field :failure_count, -> { Integer }, optional: false, nullable: false
      # Callbacks the contact asked for.
      field :callback_count, -> { Integer }, optional: false, nullable: false
      # Times the contact asked to be called on another number.
      field :redirect_count, -> { Integer }, optional: false, nullable: false
      # Set when the contact asked not to be called, the lead was removed, or the campaign stopped. The lead isn't called again.
      field :do_not_call, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Why the lead won't be called again; unset while it may be.
      field :terminal_disposition, -> { ::Elevenlabs::Types::TerminalDisposition }, optional: false, nullable: false
      # When the lead joined the campaign; unset on older leads.
      field :created_at_unix, -> { Integer }, optional: false, nullable: true
      field :updated_at_unix, -> { Integer }, optional: false, nullable: false
      # The dynamic variables submitted for the lead, with secrets redacted.
      field :dynamic_variables, -> { Object }, optional: false, nullable: false
      field :overrides, -> { ::Elevenlabs::Types::FlattenedConfigOverrides }, optional: false, nullable: false
      # The lead's latest message delivery; set on message campaigns.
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
