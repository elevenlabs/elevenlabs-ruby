# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentIssueResponseModel < ::Elevenlabs::Internal::Types::Model
      field :issue_id, -> { String }, optional: false, nullable: false
      # Deprecated: use `issue_id`.
      field :agentqa_ticket_id, -> { String }, optional: false, nullable: false
      field :workspace_id, -> { String }, optional: false, nullable: false
      field :owner_user_id, -> { String }, optional: false, nullable: false
      field :agent_id, -> { String }, optional: false, nullable: false
      field :needs_clustering, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # One-line headline for the agent issue. None only on issues created before titles existed.
      field :title, -> { String }, optional: false, nullable: true
      # Always null. Issue types are labels, written as `issue_type:<value>`.
      field :issue_type, -> { Object }, optional: true, nullable: true
      field :labels, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :conversation_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      field :first_seen_unix_secs, -> { Integer }, optional: false, nullable: true
      field :last_seen_unix_secs, -> { Integer }, optional: false, nullable: true
      field :qa_comment, -> { String }, optional: false, nullable: true
      # Discussion of how to resolve the agent issue, oldest first.
      field :comments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::IssueCommentResponseModel] }, optional: false, nullable: false
      # Deprecated: use `comments`.
      field :ticket_comments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::IssueCommentResponseModel] }, optional: false, nullable: false
      field :turn_comments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TurnCommentResponseModel] }, optional: false, nullable: false
      field :status, -> { ::Elevenlabs::Types::AgentIssueStatus }, optional: false, nullable: false
      field :priority, -> { ::Elevenlabs::Types::AgentIssuePriority }, optional: false, nullable: false
      field :priority_changes, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::IssuePriorityChangeResponseModel] }, optional: false, nullable: false
      field :status_changes, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::IssueStatusChangeResponseModel] }, optional: false, nullable: false
      # The agent issue this one was merged into, set while its status is 'merged'.
      field :merged_into_issue_id, -> { String }, optional: true, nullable: true
      # Deprecated: use `merged_into_issue_id`.
      field :merged_into_ticket_id, -> { String }, optional: true, nullable: true
      field :source, -> { ::Elevenlabs::Types::AgentIssueSource }, optional: false, nullable: false
      field :assignee_user_id, -> { String }, optional: false, nullable: true
      field :created_at_unix_secs, -> { Integer }, optional: false, nullable: false
      field :updated_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # Where the list's `search` query matched. Set only on searched lists.
      field :search_match, -> { ::Elevenlabs::Types::IssueSearchMatchResponseModel }, optional: true, nullable: true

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
