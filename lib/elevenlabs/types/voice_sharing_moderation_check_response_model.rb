# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceSharingModerationCheckResponseModel < ::Elevenlabs::Internal::Types::Model
      # The date the moderation check was made in Unix time.
      field :date_checked_unix, -> { Integer }, optional: true, nullable: true
      # The name value of the voice.
      field :name_value, -> { String }, optional: true, nullable: true
      # Whether the name check was successful.
      field :name_check, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # The description value of the voice.
      field :description_value, -> { String }, optional: true, nullable: true
      # Whether the description check was successful.
      field :description_check, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # A list of sample IDs.
      field :sample_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # A list of sample checks.
      field :sample_checks, -> { ::Elevenlabs::Internal::Types::Array[Float] }, optional: true, nullable: true
      # A list of captcha IDs.
      field :captcha_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # A list of CAPTCHA check values.
      field :captcha_checks, -> { ::Elevenlabs::Internal::Types::Array[Float] }, optional: true, nullable: true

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
