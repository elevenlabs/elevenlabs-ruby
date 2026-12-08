# frozen_string_literal: true

module Elevenlabs
  module Types
    # Status of a caller held in the concurrency wait queue. Sent once when the wait
    # starts (`waiting`) and once when it ends: `admitted` when the caller is connected
    # to the agent, or `timed_out` right before the connection is closed with code 4300.
    # Hold audio arrives as regular `audio` events while the caller waits.
    class QueueStatus < ::Elevenlabs::Internal::Types::Model
      # Data for concurrency wait-queue status events.
      field :queue_status_event, -> { ::Elevenlabs::Types::QueueStatusQueueStatusEvent }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::QueueStatusType }, optional: true, nullable: false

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
