# frozen_string_literal: true

module Elevenlabs
  module Types
    # Permanently remove a previously-cancelled calendar event.
    #
    # This delete tool is the irreversible follow-up to cancel_calendar_event.
    # The backend rejects the call (422) if the event hasn't been
    # cancelled yet, so the only safe path is cancel-then-delete.
    class DeleteCalendarEventParams < ::Elevenlabs::Internal::Types::Model
      field :smb_tool_type, -> { ::Elevenlabs::Types::DeleteCalendarEventParamsSmbToolType }, optional: true, nullable: false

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
