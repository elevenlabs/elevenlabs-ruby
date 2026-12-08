# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Types
      class ListSimilarVoicesRequest < ::Elevenlabs::Internal::Types::Model
        # Voice category used for filtering
        field :category, -> { ::Elevenlabs::Voices::Types::FindSimilarVoicesVoicesRequestCategory }, optional: true, nullable: true
        # Gender used for filtering
        field :gender, -> { String }, optional: true, nullable: true
        # Age used for filtering
        field :age, -> { String }, optional: true, nullable: true
        # Use-case used for filtering
        field :use_cases, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
        # Filter voices with a minimum notice period of the given number of days.
        field :min_notice_period_days, -> { Integer }, optional: true, nullable: true
        # Include/exclude voices with custom rates
        field :include_custom_rates, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # Include/exclude voices that are live moderated
        field :include_live_moderated, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # Filter voices by public owner ID
        field :owner_id, -> { String }, optional: true, nullable: true
        field :audio_file, -> { String }, optional: true, nullable: false
        # Threshold for voice similarity between provided sample and library voices. Values range from 0 to 2. The smaller the value the more similar voices will be returned.
        field :similarity_threshold, -> { Float }, optional: true, nullable: true
        # Number of most similar voices to return. If similarity_threshold is provided, less than this number of voices may be returned. Values range from 1 to 100.
        field :top_k, -> { Integer }, optional: true, nullable: true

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
end
