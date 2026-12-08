# frozen_string_literal: true

module Elevenlabs
  module Types
    # A closure or time-off entry.
    class HolidayResponseModel < ::Elevenlabs::Internal::Types::Model
      # Display name of the closure or time off.
      field :name, -> { String }, optional: false, nullable: false
      # Represents a calendar date as individual numeric components.
      field :start_date, -> { ::Elevenlabs::Types::DateModel }, optional: false, nullable: false
      # Represents a calendar date as individual numeric components.
      field :end_date, -> { ::Elevenlabs::Types::DateModel }, optional: false, nullable: false
      # Whether the entry closes the target for the whole range or replaces its working hours.
      field :holiday_type, -> { ::Elevenlabs::Types::HolidayType }, optional: true, nullable: false
      # Replacement working hours when holiday_type is 'override'.
      field :override_hours, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TimeRangeModel] }, optional: true, nullable: true
      # What a time-off entry blocks: a staff member, an asset, or a location.
      field :time_off_type, -> { ::Elevenlabs::Types::TimeOffType }, optional: false, nullable: false
      # The staff member or asset ID; required when time_off_type is 'staff' or 'asset'.
      field :resource_id, -> { String }, optional: true, nullable: true
      # For LOCATION type: the location this closure applies to.
      field :location_id, -> { String }, optional: true, nullable: true
      # Optional note on why the closure or time off happens, up to 500 characters.
      field :reason, -> { String }, optional: true, nullable: true
      # The closure or time-off entry's ID.
      field :id, -> { String }, optional: false, nullable: false
      # When the entry was created, as a Unix timestamp in seconds.
      field :created_at_unix, -> { Integer }, optional: false, nullable: false
      # When the entry was last updated, as a Unix timestamp in seconds.
      field :updated_at_unix, -> { Integer }, optional: false, nullable: false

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
