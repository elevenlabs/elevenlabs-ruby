# frozen_string_literal: true

module Elevenlabs
  module Types
    # Not used. Make sure you anticipate new types in the future.
    class ChapterContentBlockExtendableNodeResponseModel < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::ChapterContentBlockExtendableNodeResponseModelType }, optional: false, nullable: false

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
