# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetAgentTestFolderResponseModel < ::Elevenlabs::Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      # The path from the root folder to the current folder.
      field :folder_path, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AgentTestFolderPathSegmentResponseModel] }, optional: true, nullable: false
      # The number of direct children (tests and subfolders) in this folder
      field :children_count, -> { Integer }, optional: true, nullable: false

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
