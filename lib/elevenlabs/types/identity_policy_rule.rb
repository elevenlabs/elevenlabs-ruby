# frozen_string_literal: true

module Elevenlabs
  module Types
    # Recognizes an end user the conversation established by `verification_method`.
    #
    # Fields a rule gains later narrow what it matches and default to matching
    # anything, so a stored rule keeps its meaning.
    class IdentityPolicyRule < ::Elevenlabs::Internal::Types::Model
      field :verification_method, -> { ::Elevenlabs::Types::IdentityVerificationMethod }, optional: false, nullable: false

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
