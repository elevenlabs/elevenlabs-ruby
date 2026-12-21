# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionConversationAnalysis < ::Elevenlabs::Internal::Types::Model
      field :title, -> { String }, optional: false, nullable: true
      field :summary, -> { String }, optional: false, nullable: true
      # What the caller wanted, e.g. Book Appointment.
      field :intent, -> { String }, optional: false, nullable: true
      field :priority, -> { ::Elevenlabs::Types::PriorityIntent }, optional: false, nullable: true
      # As the app's Spam view shows it: the owner's own decision when they made one, else the call analysis', which never counts an emergency or a call that produced a booking, order or quote.
      field :is_spam, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
