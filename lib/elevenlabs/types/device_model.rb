# frozen_string_literal: true

module Elevenlabs
  module Types
    # Device information.
    #
    # Spec: https://schema.ocsf.io/1.6.0/objects/device
    class DeviceModel < ::Elevenlabs::Internal::Types::Model
      # IP address
      field :ip, -> { String }, optional: true, nullable: true
      # Device hostname
      field :hostname, -> { String }, optional: true, nullable: true
      # Device type ID (99 = Unknown)
      field :type_id, -> { Integer }, optional: true, nullable: false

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
