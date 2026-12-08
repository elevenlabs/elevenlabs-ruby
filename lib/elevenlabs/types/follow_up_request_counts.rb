# frozen_string_literal: true

module Elevenlabs
  module Types
    class FollowUpRequestCounts < ::Elevenlabs::Internal::Types::Model
      # How many times contacts asked.
      field :requested, -> { Integer }, optional: false, nullable: false
      # Requests by what the campaign did about them; adds up to `requested`. Missing keys mean none.
      field :requested_by_disposition, -> { ::Elevenlabs::Internal::Types::Hash[String, Integer] }, optional: false, nullable: false
      # Leads that asked at least once.
      field :distinct_leads, -> { Integer }, optional: false, nullable: false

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
