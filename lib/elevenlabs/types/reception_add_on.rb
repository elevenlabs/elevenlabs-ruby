# frozen_string_literal: true

module Elevenlabs
  module Types
    # A standalone add-on that can be tacked onto a service or rental booking.
    #
    # An add-on is a small, free-form extra (e.g. "Hot towel", "Valet parking")
    # that extends the parent booking's duration and total price without
    # creating a separate calendar event.
    class ReceptionAddOn < ::Elevenlabs::Internal::Types::Model
      # Stable identifier used by booking requests and calendar snapshots. Survives name/price edits, so rebooking and reporting stay consistent.
      field :id, -> { String }, optional: true, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :description, -> { String }, optional: true, nullable: false
      # Minutes added to the parent booking when this add-on is selected.
      field :add_duration_minutes, -> { Integer }, optional: true, nullable: false
      # Amount added to the parent booking's total when this add-on is selected.
      field :add_price, -> { Float }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(add_duration_minutes, 'add_duration_minutes', min: 0, max: 43_200)
        Validator.validate_number!(add_price, 'add_price', min: 0)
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
