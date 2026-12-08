# frozen_string_literal: true

module Elevenlabs
  module Types
    # A single behavioral rule for the agent.
    class AgentRule < ::Elevenlabs::Internal::Types::Model
      field :title, -> { String }, optional: false, nullable: false
      field :description, -> { String }, optional: false, nullable: false
      # How strictly the receptionist follows a rule.
      field :priority, -> { ::Elevenlabs::Types::RulePriority }, optional: true, nullable: false
      # ID of the rule.
      field :id, -> { String }, optional: true, nullable: false
      # Unix timestamp (seconds since epoch)
      field :created_at_unix, -> { Integer }, optional: true, nullable: false
      # When the rule was last edited, as a Unix timestamp in seconds; unset until its first edit.
      field :updated_at_unix, -> { Integer }, optional: true, nullable: true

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
