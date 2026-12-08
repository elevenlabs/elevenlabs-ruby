# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateManualIssueRequestModel < ::Elevenlabs::Internal::Types::Model
      # One-line headline shown in the issues list. Defaults to one derived from qa_comment.
      field :title, -> { String }, optional: true, nullable: true
      # What the agent issue is about, e.g. a follow-up task for the agent.
      field :qa_comment, -> { String }, optional: false, nullable: false
      # How urgently the agent issue needs attention.
      field :priority, -> { ::Elevenlabs::Types::AgentIssuePriority }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(title, 'title', min_length: 1, max_length: 120)
        ::Elevenlabs::Validator.validate_string!(qa_comment, 'qa_comment', min_length: 1, max_length: 10_000)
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
