# frozen_string_literal: true

module Elevenlabs
  module Types
    # Which end users an agent feature recognizes. Each feature that acts for an end
    # user embeds its own, with its own default.
    class IdentityPolicyOutput < ::Elevenlabs::Internal::Types::Model
      # The end user is recognized when any rule matches. `workspace_asserted`: ids your backend sends through the API, your webhooks or your own app. `challenge_verified`: identities the user proved through a challenge. `provider_asserted`: platform-provided ids, the account a user messages from as the platform (Slack, WhatsApp, Telegram) reports it; ElevenLabs does not verify who uses the account. `unverified`: identities nobody verified, such as a caller's phone number, which can be spoofed.
      field :rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::IdentityPolicyRule] }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(rules, 'rules', min_items: 1)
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
