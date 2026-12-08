# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateAgentIssueRequestModel < ::Elevenlabs::Internal::Types::Model
      # Conversation this agent issue is about.
      field :conversation_id, -> { String }, optional: false, nullable: false
      # One-line headline shown in the issues list. Defaults to one derived from the comments, falling back to the conversation's summary title. Ignored when the comment is added to the conversation's open issue.
      field :title, -> { String }, optional: true, nullable: true
      # The problem this agent issue is about, covering the whole conversation rather than a single turn.
      field :qa_comment, -> { String }, optional: true, nullable: true
      # Optional turn-level comments on what went wrong.
      field :turn_comments, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TurnCommentRequestModel] }, optional: true, nullable: false
      # How urgently the agent issue needs attention. If the conversation already has an open issue, it is raised to this priority when lower.
      field :priority, -> { ::Elevenlabs::Types::AgentIssuePriority }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(title, 'title', min_length: 1, max_length: 120)
        ::Elevenlabs::Validator.validate_string!(qa_comment, 'qa_comment', min_length: 1, max_length: 10_000)
        ::Elevenlabs::Validator.validate_array!(turn_comments, 'turn_comments', max_items: 200)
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
