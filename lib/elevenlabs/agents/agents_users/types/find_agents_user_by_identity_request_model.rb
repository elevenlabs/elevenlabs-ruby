# frozen_string_literal: true

module Elevenlabs
  module Agents
    module AgentsUsers
      module Types
        class FindAgentsUserByIdentityRequestModel < ::Elevenlabs::Internal::Types::Model
          # Namespace of the identity, e.g. `external` for the `user_id` a conversation initiation webhook or API request gave, or `email`.
          field :namespace, -> { String }, optional: true, nullable: false
          # Value of the identity.
          field :value, -> { String }, optional: false, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_string!(value, 'value', min_length: 1)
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
