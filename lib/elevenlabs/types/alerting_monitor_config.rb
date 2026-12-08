# frozen_string_literal: true

module Elevenlabs
  module Types
    class AlertingMonitorConfig < ::Elevenlabs::Internal::Types::Model
      # Whether this monitor is enabled and can notify
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Failure rate threshold at which this monitor can notify.
      field :threshold, -> { Float }, optional: true, nullable: true
      # Relative increase over the trailing baseline at which this monitor can notify (0.2 = 20% above baseline, 0 = any failure). For conversation_volume_drop it is the share of the usual volume that must be missing, between 0.1 and 0.9 (0.5 = half).
      field :relative_increase_threshold, -> { Float }, optional: true, nullable: true
      # Minimum failures in the window before this monitor can fire.
      field :min_failure_count, -> { Integer }, optional: true, nullable: true
      # Minimum trailing buckets with traffic before spike detection can fire.
      field :min_history_bucket_count, -> { Integer }, optional: true, nullable: true
      # Minimum samples in the window before this monitor can fire.
      field :min_sample_count, -> { Integer }, optional: true, nullable: true
      # How many suspect buckets within the lookback window are required to promote a suspect to an alert.
      field :suspect_trigger_threshold, -> { Integer }, optional: true, nullable: true
      # How many minutes an alert can stay inactive before it is auto-resolved.
      field :auto_resolve_after_inactive_minutes, -> { Integer }, optional: true, nullable: true

      def validate!
        Validator.validate_number!(threshold, 'threshold', min: 0, max: 1)
        Validator.validate_number!(relative_increase_threshold, 'relative_increase_threshold', min: 0, max: 10)
        ::Elevenlabs::Validator.validate_integer!(min_failure_count, 'min_failure_count', min: 1)
        ::Elevenlabs::Validator.validate_integer!(min_history_bucket_count, 'min_history_bucket_count', min: 1)
        ::Elevenlabs::Validator.validate_integer!(min_sample_count, 'min_sample_count', min: 1)
        ::Elevenlabs::Validator.validate_integer!(suspect_trigger_threshold, 'suspect_trigger_threshold', min: 1, max: 10)
        ::Elevenlabs::Validator.validate_integer!(auto_resolve_after_inactive_minutes, 'auto_resolve_after_inactive_minutes', min: 1)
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
