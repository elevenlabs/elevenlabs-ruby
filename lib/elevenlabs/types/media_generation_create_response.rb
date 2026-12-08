# frozen_string_literal: true

module Elevenlabs
  module Types
    # A newly queued media generation; fetch the GET endpoint for the output.
    class MediaGenerationCreateResponse < ::Elevenlabs::Internal::Types::Model
      # The unique identifier of the generation. Pass it to the corresponding GET endpoint to retrieve the output.
      field :id, -> { String }, optional: false, nullable: false
      # A newly created generation is always `pending`.
      field :status, -> { ::Elevenlabs::Types::MediaGenerationCreateResponseStatus }, optional: false, nullable: false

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
