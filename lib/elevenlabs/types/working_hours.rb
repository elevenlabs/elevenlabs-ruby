# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkingHours < ::Elevenlabs::Internal::Types::Model
      # Open time ranges per day of the week, keyed 0 (Monday) to 6 (Sunday). A day with no ranges is closed.
      field :hours, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TimeRangeModel]] }, optional: true, nullable: false
      # Timezone of these hours. Null uses the business's timezone.
      field :timezone, -> { String }, optional: true, nullable: true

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
