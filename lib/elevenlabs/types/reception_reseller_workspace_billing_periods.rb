# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionResellerWorkspaceBillingPeriods < ::Elevenlabs::Internal::Types::Model
      field :workspace_id, -> { String }, optional: false, nullable: false
      field :business_name, -> { String }, optional: false, nullable: false
      # Your own key-value pairs for the workspace.
      field :metadata, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # Closed periods, newest first.
      field :periods, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionResellerBillingPeriod] }, optional: false, nullable: false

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
