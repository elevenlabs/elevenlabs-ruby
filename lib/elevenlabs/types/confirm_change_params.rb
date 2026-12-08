# frozen_string_literal: true

module Elevenlabs
  module Types
    # The owner's spoken answer to changes the assistant read back to them.
    #
    # Runs in the agent runtime rather than Reception: it needs the conversation's
    # chat to check the owner actually answered after hearing the changes.
    class ConfirmChangeParams < ::Elevenlabs::Internal::Types::Model
      field :smb_tool_type, -> { ::Elevenlabs::Types::ConfirmChangeParamsSmbToolType }, optional: true, nullable: false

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
