# frozen_string_literal: true

module Elevenlabs
  module Types
    # Allows the agent to update the conversation state (e.g. dynamic variables)
    # using user-defined expressions.
    class UpdateStateToolConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :system_tool_type, -> { ::Elevenlabs::Types::UpdateStateToolConfigOutputSystemToolType }, optional: false, nullable: false
      # List of state updates to apply.
      field :updates, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::StateUpdateOutput] }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(updates, 'updates', max_items: 50)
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
