# frozen_string_literal: true

module Elevenlabs
  module Types
    # Deliver the result to specific configured flows webhooks.
    class WebhookTargetIDs < ::Elevenlabs::Internal::Types::Model
      # Send the result to the listed flows webhooks.
      field :type, -> { ::Elevenlabs::Types::WebhookTargetIDsType }, optional: false, nullable: false
      # The IDs of the workspace flows webhooks to deliver the result to. Each must be one of the workspace's configured flows webhooks.
      field :ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(ids, 'ids', min_items: 1)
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
