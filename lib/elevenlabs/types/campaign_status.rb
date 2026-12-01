# frozen_string_literal: true

module Elevenlabs
  module Types
    module CampaignStatus
      extend ::Elevenlabs::Internal::Types::Enum

      DRAFT = :draft
      ACTIVE = :active
      PAUSED = :paused
      STOPPING = :stopping
      STOPPED = :stopped
      COMPLETED = :completed
      FAILED = :failed
      ATTENTION = :attention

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
