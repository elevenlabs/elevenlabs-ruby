# frozen_string_literal: true

module Elevenlabs
  module Types
    # Alerting configuration used at both per-agent and per-workspace level.
    # Cascade order for per-monitor threshold and auto-resolve: agent → workspace →
    # system default.
    class AlertingSettings < ::Elevenlabs::Internal::Types::Model
      # Alerting configuration keyed by monitor name.
      field :monitor_configs, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::AlertingMonitorConfig] }, optional: true, nullable: false
      # How many minutes an alert can stay inactive before it is auto-resolved. Unset values fall through to the next layer.
      field :auto_resolve_after_inactive_minutes, -> { Integer }, optional: true, nullable: true
      # Environments whose conversations are monitored, e.g. ``['production']``. The list must include ``production``. Unset values fall through to the next layer; when no layer sets it, every environment is monitored.
      field :environments, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # Delivery channels for alert lifecycle notifications. Stacked with other layers and deduped by ``webhook_id``, PagerDuty ``connection_id``, or Slack ``(connection_id, channel_id)``.
      field :notifiers, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AlertingSettingsNotifiersItem] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(auto_resolve_after_inactive_minutes, 'auto_resolve_after_inactive_minutes', min: 1)
        ::Elevenlabs::Validator.validate_array!(environments, 'environments', min_items: 1, max_items: 20)
        ::Elevenlabs::Validator.validate_array!(notifiers, 'notifiers', max_items: 10)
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
