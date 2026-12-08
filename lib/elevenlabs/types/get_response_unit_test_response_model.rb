# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetResponseUnitTestResponseModel < ::Elevenlabs::Internal::Types::Model
      # The access information for the requesting user on this test.
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: true, nullable: false
      # Metadata of a conversation this test was created from (if applicable).
      field :from_conversation_metadata, -> { ::Elevenlabs::Types::TestFromConversationMetadataOutput }, optional: true, nullable: true
      # Dynamic variables to replace in the agent config during testing
      field :dynamic_variables, -> { Object }, optional: true, nullable: false
      field :chat_history, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ConversationHistoryTranscriptCommonModelOutput] }, optional: true, nullable: false
      # Simulate the test as if the conversation originated from this channel.
      field :conversation_initiation_source, -> { ::Elevenlabs::Types::ConversationInitiationSource }, optional: true, nullable: false
      # The environment to resolve environment-specific variable values against when running this test (URL, headers, auth connections). If not provided, defaults to 'production'. For simulation tests, simulation_environment takes precedence when set.
      field :environment, -> { String }, optional: true, nullable: true
      field :type, -> { ::Elevenlabs::Types::GetResponseUnitTestResponseModelType }, optional: true, nullable: false
      # A prompt that evaluates whether the agent's response is successful. Should return True or False.
      field :success_condition, -> { String }, optional: true, nullable: false
      # Non-empty list of example responses that should be considered successful
      field :success_examples, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentSuccessfulResponseExample] }, optional: true, nullable: false
      # Non-empty list of example responses that should be considered failures
      field :failure_examples, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentFailureResponseExample] }, optional: true, nullable: false
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_array!(chat_history, 'chat_history', max_items: 200)
        ::Elevenlabs::Validator.validate_array!(success_examples, 'success_examples', max_items: 5)
        ::Elevenlabs::Validator.validate_array!(failure_examples, 'failure_examples', max_items: 5)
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
