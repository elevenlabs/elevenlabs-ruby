# frozen_string_literal: true

module Elevenlabs
  module Types
    # Permanently remove a previously-cancelled group session.
    #
    # Group analogue of ``delete_calendar_event``: cancel
    # (``cancel_group_session_for_all``) is the soft, history-preserving step;
    # this tool is the irreversible follow-up that drops the row from Mongo
    # and the staff Google Calendar entirely. The backend rejects the call
    # (422) if the session hasn't been cancelled yet, so the only safe path
    # is cancel-then-delete.
    class DeleteGroupSessionParams < ::Elevenlabs::Internal::Types::Model
      field :smb_tool_type, -> { ::Elevenlabs::Types::DeleteGroupSessionParamsSmbToolType }, optional: true, nullable: false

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
