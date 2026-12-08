# frozen_string_literal: true

module Elevenlabs
  module Types
    class MergeAgentIssuesRequestModel < ::Elevenlabs::Internal::Types::Model
      # Open issues of the same agent to fold into this one. They are kept with status 'merged', pointing at this issue.
      field :source_issue_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Deprecated: use `source_issue_ids`.
      field :source_ticket_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_array!(source_issue_ids, 'source_issue_ids', min_items: 1, max_items: 50)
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
