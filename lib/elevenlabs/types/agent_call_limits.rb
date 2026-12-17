# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentCallLimits < ::Elevenlabs::Internal::Types::Model
      # The maximum number of concurrent conversations. -1 indicates that there is no maximum
      field :agent_concurrency_limit, -> { Integer }, optional: true, nullable: false
      # The maximum number of conversations per day. -1 indicates that there is no maximum
      field :daily_limit, -> { Integer }, optional: true, nullable: false
      # Whether to enable bursting. If true, exceeding workspace concurrency limit will be allowed up to 3 times the limit. Calls will be charged at double rate when exceeding the limit.
      field :bursting_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
