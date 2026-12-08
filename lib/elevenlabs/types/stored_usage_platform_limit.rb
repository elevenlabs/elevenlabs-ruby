# frozen_string_literal: true

module Elevenlabs
  module Types
    # Platform limit with usage stored in Firestore. Example: credit usage tracked in Firestore.
    class StoredUsagePlatformLimit < ::Elevenlabs::Internal::Types::Model
      field :limit, -> { Integer }, optional: true, nullable: true
      # Current usage
      field :usage, -> { Integer }, optional: true, nullable: false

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
