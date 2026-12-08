# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Tests
      module Folders
        module Types
          class BodyUpdateAgentTestFolderV1ConvaiAgentTestingFoldersFolderIDPatch < ::Elevenlabs::Internal::Types::Model
            # The folder ID.
            field :folder_id, -> { String }, optional: false, nullable: false
            # The new name for the folder
            field :name, -> { String }, optional: false, nullable: false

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
    end
  end
end
