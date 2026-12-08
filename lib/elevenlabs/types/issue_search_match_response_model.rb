# frozen_string_literal: true

module Elevenlabs
  module Types
    class IssueSearchMatchResponseModel < ::Elevenlabs::Internal::Types::Model
      field :field, -> { ::Elevenlabs::Types::IssueSearchMatchField }, optional: false, nullable: false
      # Whitespace-collapsed excerpt around the match, with an ellipsis where it was cut.
      field :snippet, -> { String }, optional: false, nullable: false
      # Offset of the match in `snippet`.
      field :highlight_start, -> { Integer }, optional: false, nullable: false
      # Exclusive end offset of the match in `snippet`.
      field :highlight_end, -> { Integer }, optional: false, nullable: false
      # The commented turn, set when `field` is 'turn_comment'.
      field :turn_index, -> { Integer }, optional: true, nullable: true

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
