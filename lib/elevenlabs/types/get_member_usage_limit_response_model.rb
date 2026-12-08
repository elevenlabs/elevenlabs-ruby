# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetMemberUsageLimitResponseModel < ::Elevenlabs::Internal::Types::Model
      # Monthly credit usage limit of the member or service account. Null when no limit is set.
      field :usage_limit, -> { Integer }, optional: false, nullable: true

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
