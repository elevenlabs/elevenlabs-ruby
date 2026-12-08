# frozen_string_literal: true

module Elevenlabs
  module Types
    class SubscriptionExtrasResponseModel < ::Elevenlabs::Internal::Types::Model
      # The concurrency of the user.
      field :concurrency, -> { Integer }, optional: false, nullable: false
      # The Convai concurrency of the user.
      field :convai_concurrency, -> { Integer }, optional: false, nullable: false
      # The Music concurrency of the user on enterprise plan.
      field :enterprise_music_concurrency, -> { Integer }, optional: true, nullable: true
      # Custom total finetunes limit for the user.
      field :music_finetunes_total_limit, -> { Integer }, optional: true, nullable: true
      # Custom monthly finetunes limit for the user.
      field :music_finetunes_monthly_limit, -> { Integer }, optional: true, nullable: true
      # Custom finetunes concurrency limit for the user.
      field :music_finetunes_concurrency_limit, -> { Integer }, optional: true, nullable: true
      # The Convai characters per minute of the user. This field is deprecated and will always return None.
      field :convai_chars_per_minute, -> { Integer }, optional: true, nullable: true
      # The Convai ASR characters per minute of the user. This field is deprecated and will always return None.
      field :convai_asr_chars_per_minute, -> { Integer }, optional: true, nullable: true
      # Whether the user's logging is disabled.
      field :force_logging_disabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user can request manual pro voice verification.
      field :can_request_manual_pro_voice_verification, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user can bypass the voice captcha.
      field :can_bypass_voice_captcha, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      field :moderation, -> { ::Elevenlabs::Types::ModerationStatusResponseModel }, optional: false, nullable: false
      # The unused characters rolled over from the previous period.
      field :unused_characters_rolled_over_from_previous_period, -> { Integer }, optional: true, nullable: true
      # The overused characters rolled over from the previous period.
      field :overused_characters_rolled_over_from_previous_period, -> { Integer }, optional: true, nullable: true
      # Data on how the subscription is being used.
      field :usage, -> { ::Elevenlabs::Types::SubscriptionUsageResponseModel }, optional: true, nullable: true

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
