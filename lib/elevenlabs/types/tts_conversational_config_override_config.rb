# frozen_string_literal: true

module Elevenlabs
  module Types
    class TtsConversationalConfigOverrideConfig < ::Elevenlabs::Internal::Types::Model
      # Whether to allow overriding the model_id field.
      field :model_id, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the voice_id field.
      field :voice_id, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the supported_voices field.
      field :supported_voices, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the stability field.
      field :stability, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the speed field.
      field :speed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the similarity_boost field.
      field :similarity_boost, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the clone_strength field.
      field :clone_strength, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the gain_db field.
      field :gain_db, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow overriding the pronunciation_dictionary_locators field.
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
