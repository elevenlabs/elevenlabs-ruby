# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentSummaryResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the agent
      field :agent_id, -> { String }, optional: false, nullable: false
      # The name of the agent
      field :name, -> { String }, optional: false, nullable: false
      # Voice ID assigned to this agent
      field :voice_id, -> { String }, optional: false, nullable: false
      # Agent tags used to categorize the agent
      field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # The creation time of the agent in unix seconds
      field :created_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # The last time the agent's main branch or agent-level settings were updated, in unix seconds
      field :updated_at_unix_secs, -> { Integer }, optional: false, nullable: false
      field :access_info, -> { ::Elevenlabs::Types::ResourceAccessInfo }, optional: false, nullable: false
      # The time of the most recent call in unix seconds, null if no calls have been made
      field :last_call_time_unix_secs, -> { Integer }, optional: true, nullable: true
      # Whether the agent is archived
      field :archived, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
