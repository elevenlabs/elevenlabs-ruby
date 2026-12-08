# frozen_string_literal: true

module Elevenlabs
  module Types
    class PolicyConfigOutput < ::Elevenlabs::Internal::Types::Model
      # IANA timezone the calling periods are read in.
      field :timezone, -> { String }, optional: true, nullable: false
      field :retry_, -> { ::Elevenlabs::Types::RetryPolicy }, optional: true, nullable: false, api_name: 'retry'
      # The weekly windows calls may be placed in.
      field :calling_periods, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::CallingPeriod] }, optional: true, nullable: false
      # Local dates in `timezone` whose calling windows replace `calling_periods`. Date ranges may not overlap.
      field :date_overrides, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DateOverride] }, optional: true, nullable: false
      # The agent's data collection items that steer follow-up calls. Each defaults
      # to the built-in item for its purpose; `null` turns it off.
      field :data_collection, -> { ::Elevenlabs::Types::DataCollectionConfig }, optional: true, nullable: false
      # Which `campaign__` dynamic variables follow-up calls get.
      field :followup_context, -> { ::Elevenlabs::Types::FollowupContextPolicy }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(calling_periods, 'calling_periods', min_items: 1)
        ::Elevenlabs::Validator.validate_array!(date_overrides, 'date_overrides', max_items: 100)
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
