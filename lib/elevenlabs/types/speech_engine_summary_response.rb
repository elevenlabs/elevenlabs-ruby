# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeechEngineSummaryResponse < ::Elevenlabs::Internal::Types::Model
      # The speech engine resource ID
      field :speech_engine_id, -> { String }, optional: false, nullable: false
      # Human-readable name for the speech engine
      field :name, -> { String }, optional: false, nullable: false
      # Voice ID assigned to this speech engine
      field :voice_id, -> { String }, optional: false, nullable: false
      # Creation time in Unix seconds
      field :created_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # Last update time in Unix seconds
      field :updated_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # Arbitrary tags for categorization and filtering
      field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: false, nullable: false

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
