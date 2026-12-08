# frozen_string_literal: true

module Elevenlabs
  module Types
    # Reference to a tool for unit test evaluation.
    class ReferencedToolCommonModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the tool
      field :id, -> { String }, optional: false, nullable: false
      # The type of the tool
      field :type, -> { ::Elevenlabs::Types::ReferencedToolCommonModelType }, optional: false, nullable: false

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
