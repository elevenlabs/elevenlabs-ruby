# frozen_string_literal: true

module Elevenlabs
  module Types
    class LibraryVoiceResponse < ::Elevenlabs::Internal::Types::Model
      # The public owner id of the voice.
      field :public_owner_id, -> { String }, optional: false, nullable: false
      # The id of the voice.
      field :voice_id, -> { String }, optional: false, nullable: false
      # The date the voice was added to the library in Unix time.
      field :date_unix, -> { Integer }, optional: false, nullable: false
      # The name of the voice.
      field :name, -> { String }, optional: false, nullable: false
      # The accent of the voice.
      field :accent, -> { String }, optional: false, nullable: false
      # The gender of the voice.
      field :gender, -> { String }, optional: false, nullable: false
      # The age of the voice.
      field :age, -> { String }, optional: false, nullable: false
      # The descriptive of the voice.
      field :descriptive, -> { String }, optional: false, nullable: false
      # The use case of the voice.
      field :use_case, -> { String }, optional: false, nullable: false
      # The category of the voice.
      field :category, -> { ::Elevenlabs::Types::LibraryVoiceResponseCategory }, optional: false, nullable: false
      # The language of the voice.
      field :language, -> { String }, optional: true, nullable: true
      # The locale of the voice.
      field :locale, -> { String }, optional: true, nullable: true
      # The description of the voice.
      field :description, -> { String }, optional: true, nullable: true
      # The preview URL of the voice.
      field :preview_url, -> { String }, optional: true, nullable: true
      # The usage character count of the voice in the last year.
      field :usage_character_count1y, -> { Integer }, optional: false, nullable: false, api_name: 'usage_character_count_1y'
      # The usage character count of the voice in the last 7 days.
      field :usage_character_count7d, -> { Integer }, optional: false, nullable: false, api_name: 'usage_character_count_7d'
      # The play API usage character count of the voice in the last year.
      field :play_api_usage_character_count1y, -> { Integer }, optional: false, nullable: false, api_name: 'play_api_usage_character_count_1y'
      # The number of times the voice has been cloned.
      field :cloned_by_count, -> { Integer }, optional: false, nullable: false
      # The rate multiplier of the voice.
      field :rate, -> { Float }, optional: true, nullable: true
      # The rate of the voice in USD per 1000 credits. null if default
      field :fiat_rate, -> { Float }, optional: true, nullable: true
      # Whether free users are allowed to use the voice.
      field :free_users_allowed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether live moderation is enabled for the voice.
      field :live_moderation_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the voice is featured.
      field :featured, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The verified languages of the voice.
      field :verified_languages, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VerifiedVoiceLanguageResponseModel] }, optional: true, nullable: true
      # The notice period of the voice.
      field :notice_period, -> { Integer }, optional: true, nullable: true
      # The Instagram username of the voice.
      field :instagram_username, -> { String }, optional: true, nullable: true
      # The Twitter username of the voice.
      field :twitter_username, -> { String }, optional: true, nullable: true
      # The YouTube username of the voice.
      field :youtube_username, -> { String }, optional: true, nullable: true
      # The TikTok username of the voice.
      field :tiktok_username, -> { String }, optional: true, nullable: true
      # The image URL of the voice.
      field :image_url, -> { String }, optional: true, nullable: true
      # Whether the voice was added by the user.
      field :is_added_by_user, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Whether the voice is bookmarked by the current user. Only relevant when is_added_by_user is True.
      field :is_bookmarked, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Set when a workspace setting stops the requesting workspace from adding this voice. Null does not guarantee that adding it succeeds. custom_rates_disabled_by_workspace: the voice has a custom rate and the workspace has turned off voices with custom rates.
      field :add_blocked_reason, -> { ::Elevenlabs::Types::LibraryVoiceResponseAddBlockedReason }, optional: true, nullable: true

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
