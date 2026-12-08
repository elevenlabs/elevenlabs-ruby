# frozen_string_literal: true

module Elevenlabs
  module Types
    # Client -> server message for the multi-context endpoint.
    #
    # Adds a ``context_id`` so several independent dialogue streams can be
    # multiplexed over a single socket. ``voices``/``voice_settings``/
    # ``pronunciation_dictionary_locators`` apply to a context's first message
    # (not the connection).
    class TextToDialogueMultiClientMessage < ::Elevenlabs::Internal::Types::Model
      field :inputs, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TextToDialogueMultiClientMessageInputsItem] }, optional: true, nullable: false
      field :flush, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :close_socket, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :keep_alive, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :xi_api_key, -> { String }, optional: true, nullable: false
      field :authorization, -> { String }, optional: true, nullable: false
      field :single_use_token, -> { String }, optional: true, nullable: false
      # List of voice IDs to register for the connection.
      field :voices, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Voice settings for the connection.
      field :voice_settings, -> { ::Elevenlabs::Types::TextToDialogueMultiClientMessageVoiceSettings }, optional: true, nullable: false
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TextToDialogueMultiClientMessagePronunciationDictionaryLocatorsItem] }, optional: true, nullable: false
      # Context ID for an independent dialogue stream within the socket.
      field :context_id, -> { String }, optional: true, nullable: false
      # Flush and close this context, leaving other contexts open.
      field :close_context, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
