# frozen_string_literal: true

module Elevenlabs
  module Types
    class SingleTestRunRequestModel < ::Elevenlabs::Internal::Types::Model
      # ID of the test to run
      field :test_id, -> { String }, optional: false, nullable: false
      # ID of the workflow node to run the test on. If not provided, the test will be run on the agent's default workflow node.
      field :workflow_node_id, -> { String }, optional: true, nullable: true
      # ID of the root folder to run the test on. If not provided, the test will be run on the agent's default folder.
      field :root_folder_id, -> { String }, optional: true, nullable: true
      # Name of the root folder to run the test on. If not provided, the test will be run on the agent's default folder.
      field :root_folder_name, -> { String }, optional: true, nullable: true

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
