# frozen_string_literal: true

module Elevenlabs
  module Types
    class AlertingPagerDutyNotifier < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::AlertingPagerDutyNotifierType }, optional: true, nullable: false
      field :integration_type, -> { ::Elevenlabs::Types::AlertingPagerDutyNotifierIntegrationType }, optional: true, nullable: false
      # ID of the workspace integration connection to deliver alert lifecycle notifications to. The connection's integration must have the monitoring capability and match ``integration_type``.
      field :connection_id, -> { String }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(connection_id, 'connection_id', min_length: 1)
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
