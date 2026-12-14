# frozen_string_literal: true

module Elevenlabs
  module Types
    class TurnConfig < ::Elevenlabs::Internal::Types::Model
      # Maximum wait time for the user's reply before re-engaging the user
      field :turn_timeout, -> { Float }, optional: true, nullable: false
      # How long the agent will wait for the user to start the conversation if the first message is empty. If not set, uses the regular turn_timeout.
      field :initial_wait_time, -> { Float }, optional: true, nullable: true
      # Maximum wait time since the user last spoke before terminating the call
      field :silence_end_call_timeout, -> { Float }, optional: true, nullable: false
      # Agent's eagerness to respond. Higher values make agent wait for higher turn probability.
      field :turn_eagerness, -> { ::Elevenlabs::Types::TurnEagerness }, optional: true, nullable: false
      # Controls if the agent should be more patient when user is spelling numbers and named entities.
      field :spelling_patience, -> { ::Elevenlabs::Types::SpellingPatience }, optional: true, nullable: false
      # When enabled, starts generating LLM responses during silence before full turn confidence is reached, reducing perceived latency. May increase LLM costs.
      field :speculative_turn, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # When enabled, if VAD detects no speech, attempts to re-transcribe accumulated audio at turn timeout. Disables silence discount billing while enabled for the active agent or workflow node.
      field :retranscribe_on_turn_timeout, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Version of the turn detection model to use.
      field :turn_model, -> { ::Elevenlabs::Types::TurnModel }, optional: true, nullable: false
      # Words or phrases a listener can say while the agent keeps speaking. A short utterance matches when it consists entirely of listed terms, including repetitions or combinations. Matching is case-insensitive. For example, listing "okay" and "got it" matches "Okay, got it."
      field :interruption_ignore_terms, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Language codes for which preset ignore-term categories have been activated. Stored explicitly so display is not inferred from term overlap.
      field :interruption_ignore_term_languages, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # When enabled, the curated default terms for interruption_ignore_term_languages are used in addition to interruption_ignore_terms.
      field :merge_with_default_ignore_terms, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # When interruptions are disabled, still transcribe what the user says so it can carry into the next turn. When off, user speech during a non-interruptible turn is ignored and won't trigger a turn.
      field :transcribe_on_disabled_interruptions, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Configuration for soft timeout functionality during LLM response generation.
      field :soft_timeout_config, -> { ::Elevenlabs::Types::SoftTimeoutConfig }, optional: true, nullable: false
      # When enabled, the agent politely suggests the user move somewhere quieter when it hears other voices in the background. This improves transcription and turn-taking accuracy.
      field :noisy_environment_detection, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # What the agent says when it detects a noisy environment.
      field :noisy_environment_message, -> { String }, optional: true, nullable: false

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
