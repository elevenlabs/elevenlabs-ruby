# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationProgress < ::Elevenlabs::Internal::Types::Model
      # Calls due to be placed that haven't started.
      field :scheduled, -> { Integer }, optional: false, nullable: false
      # Scheduled calls by call type. Missing keys mean none.
      field :scheduled_by_type, -> { ::Elevenlabs::Internal::Types::Hash[String, Integer] }, optional: false, nullable: false
      # WhatsApp calls waiting on the contact to grant call permission.
      field :awaiting_permission, -> { Integer }, optional: false, nullable: false
      # Calls under way.
      field :in_progress, -> { Integer }, optional: false, nullable: false
      # Ended calls whose analysis the campaign is waiting on.
      field :awaiting_analysis, -> { Integer }, optional: false, nullable: false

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
