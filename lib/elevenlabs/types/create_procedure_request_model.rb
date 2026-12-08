# frozen_string_literal: true

module Elevenlabs
  module Types
    class CreateProcedureRequestModel < ::Elevenlabs::Internal::Types::Model
      # Procedure name
      field :name, -> { String }, optional: true, nullable: false
      # Initial procedure content
      field :content, -> { String }, optional: true, nullable: false
      field :type, -> { ::Elevenlabs::Types::ProcedureType }, optional: true, nullable: false
      # When the agent should use this procedure. Empty string means this is a sub-procedure that should only start when another procedure references it. Omit this field (or send null) to keep the stored trigger, which is empty on create. Send `""` to clear it. `description` is accepted as an alias.
      field :trigger, -> { String }, optional: true, nullable: true
      # Procedure ID of the folder to create this procedure in, or null for root.
      field :folder_parent_id, -> { String }, optional: true, nullable: true
      # The condition that controls if the procedure is visible to the agent in its procedure menu. None means always visible.
      field :visibility, -> { ::Elevenlabs::Types::ProcedureVisibilityInput }, optional: true, nullable: true

      def validate!
        ::Elevenlabs::Validator.validate_string!(name, 'name', max_length: 200)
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
