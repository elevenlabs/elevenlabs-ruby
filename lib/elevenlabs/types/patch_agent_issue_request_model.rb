# frozen_string_literal: true

module Elevenlabs
  module Types
    class PatchAgentIssueRequestModel < ::Elevenlabs::Internal::Types::Model
      # If provided, updates the agent issue's title. Omit to leave unchanged.
      field :title, -> { String }, optional: true, nullable: true
      # If provided, updates the agent issue's description. Omit to leave unchanged.
      field :qa_comment, -> { String }, optional: true, nullable: true
      # If provided, updates the agent issue's status. Omit to leave unchanged.
      field :status, -> { ::Elevenlabs::Types::AgentIssueStatus }, optional: true, nullable: false
      # If provided, updates who is responsible for resolving this agent issue. Must be a workspace member with at least viewer access to the agent. Pass null to unassign. Omit to leave unchanged.
      field :assignee_user_id, -> { String }, optional: true, nullable: true
      # If provided, updates how urgently the agent issue needs attention. Pass null to clear it. Omit to leave unchanged.
      field :priority, -> { ::Elevenlabs::Types::AgentIssuePriority }, optional: true, nullable: false
      # If provided, replaces the agent issue's labels with this list. Pass an empty list to remove them all. Omit to leave unchanged. Each label is trimmed and must be 1 to 50 characters; duplicates are dropped.
      field :labels, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(title, 'title', min_length: 1, max_length: 120)
        ::Elevenlabs::Validator.validate_string!(qa_comment, 'qa_comment', min_length: 1, max_length: 10_000)
        ::Elevenlabs::Validator.validate_array!(labels, 'labels', max_items: 20)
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
