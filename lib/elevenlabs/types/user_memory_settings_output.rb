# frozen_string_literal: true

module Elevenlabs
  module Types
    class UserMemorySettingsOutput < ::Elevenlabs::Internal::Types::Model
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :scale, -> { ::Elevenlabs::Types::UserMemoryScale }, optional: true, nullable: false
      field :identity_policy, -> { ::Elevenlabs::Types::IdentityPolicyOutput }, optional: true, nullable: false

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
