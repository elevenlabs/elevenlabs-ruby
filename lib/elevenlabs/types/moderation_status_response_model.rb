# frozen_string_literal: true

module Elevenlabs
  module Types
    class ModerationStatusResponseModel < ::Elevenlabs::Internal::Types::Model
      # Whether the user is in probation.
      field :is_in_probation, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user's enterprise check nogo voice is enabled.
      field :enterprise_check_nogo_voice, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user's enterprise check block nogo voice is enabled.
      field :enterprise_check_block_nogo_voice, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the user's never live moderate is enabled.
      field :never_live_moderate, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The number of similar voice uploads that have been blocked.
      field :nogo_voice_similar_voice_upload_count, -> { Integer }, optional: false, nullable: false
      # Whether the user's enterprise background moderation is enabled.
      field :enterprise_background_moderation_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether captcha is required when creating IVCs.
      field :is_ivc_captcha_required, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The safety status of the user.
      field :safety_status, -> { ::Elevenlabs::Types::ModerationStatusResponseModelSafetyStatus }, optional: true, nullable: true
      # The warning status of the user.
      field :warning_status, -> { ::Elevenlabs::Types::ModerationStatusResponseModelWarningStatus }, optional: true, nullable: true
      # Whether the user is on the watchlist.
      field :on_watchlist, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
