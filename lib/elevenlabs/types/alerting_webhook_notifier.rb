# frozen_string_literal: true

module Elevenlabs
  module Types
    class AlertingWebhookNotifier < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::AlertingWebhookNotifierType }, optional: true, nullable: false
      # ID of the workspace webhook to deliver alert lifecycle notifications to.
      field :webhook_id, -> { String }, optional: false, nullable: false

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
