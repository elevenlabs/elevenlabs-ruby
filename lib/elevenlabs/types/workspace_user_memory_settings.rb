# frozen_string_literal: true

module Elevenlabs
  module Types
    # Workspace-wide user memory policy, applied to the memory of every agent in it.
    class WorkspaceUserMemorySettings < ::Elevenlabs::Internal::Types::Model
      # Days to retain a user's memories after their last conversation with an agent that has user memory on. None means the system default (365). A change applies to each user from their next such conversation. Unlimited retention is not expressible. Only a workspace admin can change it.
      field :retention_days, -> { Integer }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_integer!(retention_days, 'retention_days', max: 3650)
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
