# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoiceDesignPreviewResponse < ::Elevenlabs::Internal::Types::Model
      # The previews of the generated voices.
      field :previews, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::VoicePreviewResponseModel] }, optional: false, nullable: false
      # The text used to preview the voices.
      field :text, -> { String }, optional: false, nullable: false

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
