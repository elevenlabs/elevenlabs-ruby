# frozen_string_literal: true

module Elevenlabs
  module Types
    # A stored procedure plus whether the receptionist can actually run it.
    class ReceptionProcedureResponse < ::Elevenlabs::Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false
      field :trigger, -> { String }, optional: false, nullable: false
      # Step-by-step instructions, as markdown.
      field :body, -> { String }, optional: true, nullable: false
      # ID of the procedure.
      field :id, -> { String }, optional: true, nullable: false
      # Unix timestamp (seconds since epoch)
      field :created_at_unix, -> { Integer }, optional: true, nullable: false
      # When the procedure was last edited, as a Unix timestamp in seconds; unset until its first edit.
      field :updated_at_unix, -> { Integer }, optional: true, nullable: true
      # Set when the procedure was copied from an integration's template; null for procedures you create.
      field :source_key, -> { String }, optional: true, nullable: true
      # Tool API names the steps point at that the receptionist does not have. While non-empty the procedure is left off calls.
      field :missing_tools, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: false

      def validate!
        ::Elevenlabs::Validator.validate_string!(body, 'body', max_length: 40_000)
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
