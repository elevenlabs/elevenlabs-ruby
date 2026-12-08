# frozen_string_literal: true

module Elevenlabs
  module Types
    # List every customer-facing agent on the workspace.
    #
    # The assistant uses this whenever it needs to act on a specific customer-facing
    # agent (rules, config edits, etc.) so it can pick the right ``agent_id`` to pass
    # to mutating tools. Mirrors the ``list_services`` / ``list_clients``
    # pattern: read once, then mutate by id.
    class ListCustomerFacingAgentsParams < ::Elevenlabs::Internal::Types::Model
      field :smb_tool_type, -> { ::Elevenlabs::Types::ListCustomerFacingAgentsParamsSmbToolType }, optional: true, nullable: false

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
