# frozen_string_literal: true

module Elevenlabs
  module Types
    class BulkOperationCounts < ::Elevenlabs::Internal::Types::Model
      field :total, -> { Integer }, optional: false, nullable: false
      field :succeeded, -> { Integer }, optional: false, nullable: false
      field :failed, -> { Integer }, optional: false, nullable: false
      field :pending, -> { Integer }, optional: false, nullable: false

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
