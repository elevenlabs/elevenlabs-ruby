# frozen_string_literal: true

module Elevenlabs
  module History
    module Types
      class DownloadHistoryRequest < ::Elevenlabs::Internal::Types::Model
        # A list of history items to download, you can get IDs of history items and other metadata using the GET https://api.elevenlabs.io/v1/history endpoint.
        field :history_item_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
        # Output format to transcode the audio file, can be wav or default.
        field :output_format, -> { String }, optional: true, nullable: true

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
