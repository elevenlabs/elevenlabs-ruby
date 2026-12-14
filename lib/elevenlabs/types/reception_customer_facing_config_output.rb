# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionCustomerFacingConfigOutput < ::Elevenlabs::Internal::Types::Model
      field :additional_instructions, -> { String }, optional: true, nullable: false
      # Personality traits for the receptionist, e.g. `['professional', 'concise']`.
      field :tone_traits, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Details the agent should always try to collect from callers (presets + custom labels, e.g. ['full name', 'phone number']).
      field :details_to_collect, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Model the receptionist runs on. Null uses the default.
      field :llm, -> { ::Elevenlabs::Types::Llm }, optional: true, nullable: false
      # Reasoning effort for the receptionist's model, up to `medium` and only among the efforts the model supports. Null uses the model's default.
      field :reasoning_effort, -> { ::Elevenlabs::Types::LlmReasoningEffort }, optional: true, nullable: false
      # When true, the whole knowledge base is given to the receptionist up front instead of searched on each turn. Faster, but only for small knowledge bases; larger ones are still searched.
      field :disable_rag, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Filter out far-field human speech before transcription.
      field :background_voice_detection, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # How quickly the receptionist decides the caller has finished speaking.
      field :turn_eagerness, -> { ::Elevenlabs::Types::ReceptionTurnEagerness }, optional: true, nullable: false
      # ElevenLabs voice ID
      field :voice_id, -> { String }, optional: true, nullable: false
      field :language, -> { String }, optional: true, nullable: false
      # Additional language codes the agent can communicate in
      field :additional_languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # The first message the agent says when starting a conversation
      field :first_message, -> { String }, optional: true, nullable: false
      # How the receptionist's greeting plays.
      field :first_message_mode, -> { ::Elevenlabs::Types::FirstMessageMode }, optional: true, nullable: false
      # Allow the end_call system tool during conversations.
      field :enable_end_call_tool, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Allow the skip_turn system tool during conversations.
      field :enable_skip_turn_tool, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Allow the play_keypad_touch_tone (DTMF) system tool during conversations. When enabled, the receptionist can play touch-tone digits on a live call to navigate automated phone menus or answer carrier prompts such as a 'press 1 to accept' call-screening step.
      field :enable_play_keypad_touch_tone_tool, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Behavioral rules this agent must follow.
      field :agent_rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentRule] }, optional: true, nullable: false
      # Phone numbers this agent can transfer calls to.
      field :transfer_rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionTransferRule] }, optional: true, nullable: false
      # Show the business's own number, rather than the caller's, as the caller ID on transferred calls.
      field :hide_caller_number_on_transfers, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Legacy per-receptionist switch for recording after a transfer, superseded by the workspace's agent-info record_after_transfers. Only read to seed that setting for agent info saved before it existed; changing it here has no effect.
      field :record_after_transfers, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Standard operating procedures (SOPs) this agent can run on calls.
      field :procedures, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionProcedure] }, optional: true, nullable: false
      # When enabled, the receptionist may only look up or modify appointments and client records tied to the caller's verified phone number.
      field :enable_secure_mode, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # When enabled, inbound calls to US numbers are screened before the receptionist answers: calls whose caller ID failed carrier (STIR/SHAKEN) verification are rejected, and unknown callers whose caller ID the carrier could not vouch for must press a key to be connected. Forwarded calls often fail verification, so a failed forwarded call is challenged instead of rejected.
      field :enable_spam_protection, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(tone_traits, 'tone_traits', max_items: 20)
        ::Elevenlabs::Validator.validate_array!(details_to_collect, 'details_to_collect', max_items: 30)
        ::Elevenlabs::Validator.validate_array!(agent_rules, 'agent_rules', max_items: 50)
        ::Elevenlabs::Validator.validate_array!(transfer_rules, 'transfer_rules', max_items: 100)
        ::Elevenlabs::Validator.validate_array!(procedures, 'procedures', max_items: 20)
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
