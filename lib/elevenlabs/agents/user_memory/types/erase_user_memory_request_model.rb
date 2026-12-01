# frozen_string_literal: true

module Elevenlabs
  module Agents
    module UserMemory
      module Types
        class EraseUserMemoryRequestModel < ::Elevenlabs::Internal::Types::Model
          field :agent_id, -> { String }, optional: false, nullable: false
          field :user_id, -> { String }, optional: false, nullable: false
          field :opt_out, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true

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
