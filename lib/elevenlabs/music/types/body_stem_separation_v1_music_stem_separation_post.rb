# frozen_string_literal: true

module Elevenlabs
  module Music
    module Types
      class BodyStemSeparationV1MusicStemSeparationPost < ::Elevenlabs::Internal::Types::Model
        # Output format of the generated audio. Formatted as codec_sample_rate_bitrate. So an mp3 with 22.05kHz sample rate at 32kbs is represented as mp3_22050_32. MP3 with 192kbps bitrate requires you to be subscribed to Creator tier or above. PCM with 44.1kHz sample rate requires you to be subscribed to Pro tier or above. Note that the μ-law format (sometimes written mu-law, often approximated as u-law) is commonly used for Twilio audio inputs.
        field :output_format, -> { ::Elevenlabs::Types::AllowedOutputFormats }, optional: true, nullable: true
        # When enable_logging is set to false zero retention mode will be used for the request. Zero retention mode may only be used by enterprise customers.
        field :enable_logging, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
        # The audio file to separate into stems.
        field :file, -> { String }, optional: false, nullable: false
        # The id of the stem variation to use.
        field :stem_variation_id, -> { ::Elevenlabs::Music::Types::BodyStemSeparationV1MusicStemSeparationPostStemVariationID }, optional: true, nullable: false
        # Whether to sign the generated song with C2PA. Applicable only for mp3 files.
        field :sign_with_c2pa, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
