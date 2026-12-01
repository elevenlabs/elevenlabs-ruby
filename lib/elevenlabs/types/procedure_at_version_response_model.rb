# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProcedureAtVersionResponseModel < ::Elevenlabs::Internal::Types::Model
      field :procedure_id, -> { String }, optional: false, nullable: false
      field :version_id, -> { String }, optional: true, nullable: true
      field :name, -> { String }, optional: false, nullable: false
      field :content, -> { String }, optional: false, nullable: false
      field :type, -> { ::Elevenlabs::Types::ProcedureType }, optional: false, nullable: false
      field :trigger, -> { String }, optional: true, nullable: false
      field :folder_parent_id, -> { String }, optional: true, nullable: true
      field :visibility, -> { ::Elevenlabs::Types::ProcedureVisibilityOutput }, optional: true, nullable: false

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
