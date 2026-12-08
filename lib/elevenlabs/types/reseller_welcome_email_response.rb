# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerWelcomeEmailResponse < ::Elevenlabs::Internal::Types::Model
      field :copy, -> { ::Elevenlabs::Types::ResellerWelcomeCopy }, optional: false, nullable: false
      field :is_default, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      field :language, -> { ::Elevenlabs::Types::ResellerWelcomeEmailResponseLanguage }, optional: false, nullable: false
      field :allowed_placeholders, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # What the dashboard preview needs besides the copy, worked out as the send would.
      field :preview, -> { ::Elevenlabs::Types::WelcomeEmailPreview }, optional: false, nullable: false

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
