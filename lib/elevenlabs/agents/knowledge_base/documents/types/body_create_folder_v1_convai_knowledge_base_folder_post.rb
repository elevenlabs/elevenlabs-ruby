# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module Documents
        module Types
          class BodyCreateFolderV1ConvaiKnowledgeBaseFolderPost < ::Elevenlabs::Internal::Types::Model
            # A custom, human-readable name for the document.
            field :name, -> { String }, optional: false, nullable: false
            # If set, the created document or folder will be placed inside the given folder.
            field :parent_folder_id, -> { String }, optional: true, nullable: true
            # Whether to enable auto-sync for this URL document.
            field :enable_auto_sync, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
            # Whether to automatically remove the document if the URL becomes unavailable. Only applicable when auto-sync is enabled.
            field :auto_remove, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
            # Minimum frequency (in days) at which the underlying eligible documents are refreshed. The actual interval may be shorter, never longer. Defaults to 7, tightened to the parent folder's frequency if that is stricter. Only applicable when auto-sync is enabled.
            field :minimum_frequency_days, -> { Integer }, optional: true, nullable: true

            def validate!
              ::Elevenlabs::Validator.validate_string!(name, 'name', min_length: 1)
              ::Elevenlabs::Validator.validate_integer!(minimum_frequency_days, 'minimum_frequency_days', min: 1, max: 180)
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
    end
  end
end
