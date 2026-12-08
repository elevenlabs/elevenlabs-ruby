# frozen_string_literal: true

module Elevenlabs
  module Types
    class ConversationConfigOutput < ::Elevenlabs::Internal::Types::Model
      # If enabled audio will not be processed and only text will be used, use to avoid audio pricing.
      field :text_only, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The maximum duration of a conversation in seconds
      field :max_duration_seconds, -> { Integer }, optional: true, nullable: false
      # How many seconds before the maximum duration the agent tells the user the conversation is about to end. Must be less than max_duration_seconds. Null disables the warning.
      field :max_duration_warning_seconds, -> { Integer }, optional: true, nullable: true
      # The events that will be sent to the client
      field :client_events, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ClientEvent] }, optional: true, nullable: false
      field :file_input, -> { ::Elevenlabs::Types::FileInputConfig }, optional: true, nullable: false
      # Enable real-time monitoring of conversations via WebSocket
      field :monitoring_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The events that will be sent to monitoring connections.
      field :monitoring_events, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ClientEvent] }, optional: true, nullable: false
      # Configure DTMF (keypad) input collection during phone calls
      field :dtmf_input_settings, -> { ::Elevenlabs::Types::DtmfInputConfig }, optional: true, nullable: false
      field :background_sound, -> { ::Elevenlabs::Types::BackgroundSoundConfig }, optional: true, nullable: false
      # When enabled and knowledge base content is present, the LLM is instructed to report which sources it used.
      field :source_attribution, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_integer!(max_duration_warning_seconds, 'max_duration_warning_seconds', min: 1)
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
