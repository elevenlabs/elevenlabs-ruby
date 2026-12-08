# frozen_string_literal: true

module Elevenlabs
  module Types
    class DeleteUserVoiceCollectionResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the deleted voice collection.
      field :collection_id, -> { String }, optional: false, nullable: false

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
