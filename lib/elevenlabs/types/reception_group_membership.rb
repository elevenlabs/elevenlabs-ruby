# frozen_string_literal: true

module Elevenlabs
  module Types
    # Membership of an item in a single user-defined group, with its display rank inside that group.
    class ReceptionGroupMembership < ::Elevenlabs::Internal::Types::Model
      field :label, -> { String }, optional: false, nullable: false
      # 0-based display position within this group. Change it with the reorder endpoint; send back the value you read to keep the order, a membership sent without it goes to position 0.
      field :rank, -> { Integer }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(rank, 'rank', min: 0)
      end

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
