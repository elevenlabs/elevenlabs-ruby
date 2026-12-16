# frozen_string_literal: true

module Elevenlabs
  module Types
    # System tools a conversational agent can be given.
    #
    # Deliberately not named ConversationalBuiltInTools: BuiltInToolsInput and
    # BuiltInToolsOutput are part of the public API spec and the generated SDKs.
    class BuiltInToolsOutput < ::Elevenlabs::Internal::Types::Model
      # The transfer to agent tool
      field :transfer_to_agent, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The update state tool
      field :update_state, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The end call tool
      field :end_call, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The language detection tool
      field :language_detection, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The transfer to number tool
      field :transfer_to_number, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The skip turn tool
      field :skip_turn, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The play DTMF tool
      field :play_keypad_touch_tone, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false
      # The voicemail detection tool ends the call when voicemail is detected. It can leave a spoken message before hanging up, run a saved tool after the call ends, or do both.
      field :voicemail_detection, -> { ::Elevenlabs::Types::SystemToolConfigOutput }, optional: true, nullable: false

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
