# frozen_string_literal: true

module Elevenlabs
  module Types
    # Deprecated: single attachment, kept for clients that predate `files`. Ignored when `files` is set.
    class MultimodalMessageFile < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::MultimodalMessageFileType }, optional: true, nullable: false
      field :file_id, -> { String }, optional: false, nullable: false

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
