# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProcedureListItemResponseModel < ::Elevenlabs::Internal::Types::Model
      # Procedure ID
      field :procedure_id, -> { String }, optional: false, nullable: false
      # Version ID of a version of the procedure. None for a procedure never versioned.
      field :version_id, -> { String }, optional: true, nullable: true
      # Procedure name
      field :name, -> { String }, optional: true, nullable: false
      field :type, -> { ::Elevenlabs::Types::ProcedureType }, optional: false, nullable: false
      # When the agent should use this procedure. Empty string means this is a sub-procedure that should only start when another procedure references it.
      field :trigger, -> { String }, optional: true, nullable: false
      # Tool IDs referenced in the procedure content
      field :referenced_tool_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Knowledge base IDs referenced in the procedure content
      field :referenced_kb_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Procedure IDs referenced in the procedure content
      field :referenced_procedure_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Dynamic variable names used in the procedure content
      field :referenced_dynamic_variables, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Dynamic variable names written by Update state steps
      field :written_dynamic_variables, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false
      # Procedure ID of the folder this procedure is placed in. None means root.
      field :folder_parent_id, -> { String }, optional: true, nullable: true
      # The condition that controls if the procedure is visible to the agent in its procedure menu. None means always visible.
      field :visibility, -> { ::Elevenlabs::Types::ProcedureVisibilityOutput }, optional: true, nullable: false
      # True when the procedure has unpublished draft changes on this branch (a newly created or edited procedure not yet published). When true, the name, type, and trigger reflect that draft.
      field :has_draft, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false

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
