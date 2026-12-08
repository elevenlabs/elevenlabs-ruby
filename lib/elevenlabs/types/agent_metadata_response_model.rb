# frozen_string_literal: true

module Elevenlabs
  module Types
    class AgentMetadataResponseModel < ::Elevenlabs::Internal::Types::Model
      # The creation time of the agent in unix seconds
      field :created_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # The last update time of the agent in unix seconds
      field :updated_at_unix_secs, -> { Integer }, optional: false, nullable: false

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
