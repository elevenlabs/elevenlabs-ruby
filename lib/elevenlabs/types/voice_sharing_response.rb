# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceSharingResponse < ::Elevenlabs::Internal::Types::Model
      # The status of the voice sharing.
      field :status, -> { ::Elevenlabs::Types::VoiceSharingState }, optional: true, nullable: false
      # The sample ID of the history item.
      field :history_item_sample_id, -> { String }, optional: true, nullable: true
      # The Unix time, in seconds, at which the voice was shared.
      field :date_unix, -> { Integer }, optional: true, nullable: false
      # A list of whitelisted emails.
      field :whitelisted_emails, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The ID of the public owner.
      field :public_owner_id, -> { String }, optional: true, nullable: false
      # The ID of the original voice.
      field :original_voice_id, -> { String }, optional: true, nullable: false
      # Whether financial rewards are enabled.
      field :financial_rewards_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether free users are allowed.
      field :free_users_allowed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether live moderation is enabled.
      field :live_moderation_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The rate of the voice sharing.
      field :rate, -> { Float }, optional: true, nullable: true
      # The rate of the voice sharing in USD per 1000 credits.
      field :fiat_rate, -> { Float }, optional: true, nullable: true
      # The notice period of the voice sharing.
      field :notice_period, -> { Integer }, optional: true, nullable: false
      # The Unix time, in seconds, at which users who added the voice from the Voice Library lose access to it.
      field :disable_at_unix, -> { Integer }, optional: true, nullable: true
      # Whether voice mixing is allowed.
      field :voice_mixing_allowed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the voice is featured.
      field :featured, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The category of the voice.
      field :category, -> { ::Elevenlabs::Types::VoiceSharingResponseCategory }, optional: true, nullable: false
      # Whether the reader app is enabled.
      field :reader_app_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # The image URL of the voice.
      field :image_url, -> { String }, optional: true, nullable: true
      # The ban reason of the voice.
      field :ban_reason, -> { String }, optional: true, nullable: true
      # The number of likes on the voice.
      field :liked_by_count, -> { Integer }, optional: true, nullable: false
      # The number of clones on the voice.
      field :cloned_by_count, -> { Integer }, optional: true, nullable: false
      # The name of the voice.
      field :name, -> { String }, optional: true, nullable: false
      # The description of the voice.
      field :description, -> { String }, optional: true, nullable: true
      # The labels of the voice.
      field :labels, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: true, nullable: false
      # The review status of the voice.
      field :review_status, -> { ::Elevenlabs::Types::ReviewStatus }, optional: true, nullable: false
      # The review message of the voice.
      field :review_message, -> { String }, optional: true, nullable: true
      # Whether the voice is enabled in the library.
      field :enabled_in_library, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The Instagram username of the voice.
      field :instagram_username, -> { String }, optional: true, nullable: true
      # The Twitter/X username of the voice.
      field :twitter_username, -> { String }, optional: true, nullable: true
      # The YouTube username of the voice.
      field :youtube_username, -> { String }, optional: true, nullable: true
      # The TikTok username of the voice.
      field :tiktok_username, -> { String }, optional: true, nullable: true
      # The moderation check of the voice.
      field :moderation_check, -> { ::Elevenlabs::Types::VoiceSharingModerationCheckResponseModel }, optional: true, nullable: true
      # The reader restricted on of the voice.
      field :reader_restricted_on, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReaderResourceResponseModel] }, optional: true, nullable: true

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
