# frozen_string_literal: true

module Elevenlabs
  module Reception
    module PronunciationRules
      module Types
        class ReceptionSetPronunciationRulesRequest < ::Elevenlabs::Internal::Types::Model
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          field :rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ReceptionPronunciationRule] }, optional: false, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_array!(rules, 'rules', max_items: 100)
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
