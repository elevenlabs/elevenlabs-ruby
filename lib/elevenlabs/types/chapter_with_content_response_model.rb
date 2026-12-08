# frozen_string_literal: true

module Elevenlabs
  module Types
    class ChapterWithContentResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the chapter.
      field :chapter_id, -> { String }, optional: false, nullable: false
      # The name of the chapter.
      field :name, -> { String }, optional: false, nullable: false
      # The last conversion date of the chapter.
      field :last_conversion_date_unix, -> { Integer }, optional: true, nullable: true
      # The conversion progress of the chapter.
      field :conversion_progress, -> { Float }, optional: true, nullable: true
      # Whether the chapter can be downloaded.
      field :can_be_downloaded, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The state of the chapter.
      field :state, -> { ::Elevenlabs::Types::ChapterWithContentResponseModelState }, optional: false, nullable: false
      # Whether the chapter has a video.
      field :has_video, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Whether the chapter has any visual content (video, image, or text clips).
      field :has_visual_content, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # List of voice ids used by the chapter
      field :voice_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # The statistics of the chapter.
      field :statistics, -> { ::Elevenlabs::Types::ChapterStatisticsResponse }, optional: true, nullable: false
      # The last conversion error of the chapter.
      field :last_conversion_error, -> { String }, optional: true, nullable: true
      field :content, -> { ::Elevenlabs::Types::ChapterContentResponseModel }, optional: false, nullable: false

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
