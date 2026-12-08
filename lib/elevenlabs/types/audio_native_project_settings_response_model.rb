# frozen_string_literal: true

module Elevenlabs
  module Types
    class AudioNativeProjectSettingsResponseModel < ::Elevenlabs::Internal::Types::Model
      # The title of the project.
      field :title, -> { String }, optional: false, nullable: false
      # The image of the project.
      field :image, -> { String }, optional: false, nullable: false
      # The author of the project.
      field :author, -> { String }, optional: false, nullable: false
      # Whether the project is small.
      field :small, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The text color of the project.
      field :text_color, -> { String }, optional: false, nullable: false
      # The background color of the project.
      field :background_color, -> { String }, optional: false, nullable: false
      # The sessionization of the project. Specifies for how many minutes to persist the session across page reloads.
      field :sessionization, -> { Integer }, optional: false, nullable: false
      # The path of the audio file.
      field :audio_path, -> { String }, optional: true, nullable: true
      # The URL of the audio file.
      field :audio_url, -> { String }, optional: true, nullable: true
      # Current state of the project
      field :status, -> { ::Elevenlabs::Types::AudioNativeProjectSettingsResponseModelStatus }, optional: true, nullable: false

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
