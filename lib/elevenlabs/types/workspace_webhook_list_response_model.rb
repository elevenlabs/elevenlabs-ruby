# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkspaceWebhookListResponseModel < ::Elevenlabs::Internal::Types::Model
      # List of webhooks currently configured for the workspace
      field :webhooks, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::WorkspaceWebhookResponseModel] }, optional: false, nullable: false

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
