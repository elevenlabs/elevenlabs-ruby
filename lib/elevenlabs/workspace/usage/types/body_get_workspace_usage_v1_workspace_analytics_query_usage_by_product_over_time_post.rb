# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module Usage
      module Types
        class BodyGetWorkspaceUsageV1WorkspaceAnalyticsQueryUsageByProductOverTimePost < ::Elevenlabs::Internal::Types::Model
          # Start of the time range as a Unix timestamp in milliseconds. Must be at least 2020-01-01.
          field :start_time, -> { Integer }, optional: false, nullable: false
          # End of the time range as a Unix timestamp in milliseconds. Must be at least 2020-01-01.
          field :end_time, -> { Integer }, optional: false, nullable: false
          # Bucket size in seconds. Each row in the response covers this many seconds of the selected time range. For example, pass 3600 for hourly buckets, 86400 for daily buckets, or 604800 for weekly buckets. Whether `time_zone` shifts bucket boundaries depends on this value: week multiples (e.g. 604800) are calendar weeks that start Monday at local midnight; whole-day multiples that are not whole weeks (e.g. 86400) align to local midnight; whole-hour multiples up to 24 hours (e.g. 3600, 14400) align to local hour boundaries from midnight; sub-hour values and other sizes remain UTC-anchored regardless of `time_zone`.
          field :interval_seconds, -> { Integer }, optional: true, nullable: false
          field :group_by, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Workspace::Usage::Types::BodyGetWorkspaceUsageV1WorkspaceAnalyticsQueryUsageByProductOverTimePostGroupByItem] }, optional: true, nullable: true
          field :filters, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ColumnFilter] }, optional: true, nullable: true
          # IANA time zone identifier (e.g. 'America/New_York', 'Europe/London', 'UTC') used to align bucket boundaries for eligible `interval_seconds` values. Week multiples (e.g. 604800) are calendar weeks that start Monday at local midnight. Whole-day multiples that are not whole weeks start at local midnight; whole-hour multiples up to 24 hours align to local hour boundaries from midnight. Sub-hour intervals and other bucket sizes remain UTC-anchored regardless of this setting. Defaults to UTC.
          field :time_zone, -> { String }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_integer!(start_time, 'start_time', min: 1_577_836_800_000)
            ::Elevenlabs::Validator.validate_integer!(end_time, 'end_time', min: 1_577_836_800_000)
            ::Elevenlabs::Validator.validate_integer!(interval_seconds, 'interval_seconds', min: 1)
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
  end
end
