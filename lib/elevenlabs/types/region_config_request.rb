# frozen_string_literal: true

module Elevenlabs
  module Types
    class RegionConfigRequest < ::Elevenlabs::Internal::Types::Model
      # Valid Twilio region IDs.
      field :region_id, -> { ::Elevenlabs::Types::TwilioRegionID }, optional: false, nullable: false
      # Auth Token for this region
      field :token, -> { String }, optional: false, nullable: false
      # Valid Twilio edge locations.
      field :edge_location, -> { ::Elevenlabs::Types::TwilioEdgeLocation }, optional: false, nullable: false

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
