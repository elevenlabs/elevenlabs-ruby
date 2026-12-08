# frozen_string_literal: true

module Elevenlabs
  module Types
    class VerifiedVoiceLanguageResponseModel < ::Elevenlabs::Internal::Types::Model
      # The language of the voice.
      field :language, -> { String }, optional: false, nullable: false
      # The voice's model ID.
      field :model_id, -> { String }, optional: false, nullable: false
      # The voice's accent, if applicable.
      field :accent, -> { String }, optional: true, nullable: true
      # The voice's locale, if applicable.
      field :locale, -> { String }, optional: true, nullable: true
      # The voice's preview URL, if applicable.
      field :preview_url, -> { String }, optional: true, nullable: true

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
