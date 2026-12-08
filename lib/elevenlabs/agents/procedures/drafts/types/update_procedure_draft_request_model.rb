# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Procedures
      module Drafts
        module Types
          class UpdateProcedureDraftRequestModel < ::Elevenlabs::Internal::Types::Model
            # Agent ID to get the procedure draft from
            field :agent_id, -> { String }, optional: false, nullable: false
            # Branch ID to get the procedure draft from
            field :branch_id, -> { String }, optional: false, nullable: false
            # The procedure ID
            field :procedure_id, -> { String }, optional: false, nullable: false
            # Procedure name
            field :name, -> { String }, optional: false, nullable: false
            # Procedure content
            field :content, -> { String }, optional: false, nullable: false
            field :type, -> { ::Elevenlabs::Types::ProcedureType }, optional: false, nullable: false
            # When the agent should use this procedure. Empty string means this is a sub-procedure that should only start when another procedure references it. Omit this field (or send null) to keep the stored trigger, which is empty on create. Send `""` to clear it. `description` is accepted as an alias.
            field :trigger, -> { String }, optional: true, nullable: true

            def validate!
              ::Elevenlabs::Validator.validate_string!(name, 'name', max_length: 200)
              ::Elevenlabs::Validator.validate_string!(content, 'content', max_length: 50_000)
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
