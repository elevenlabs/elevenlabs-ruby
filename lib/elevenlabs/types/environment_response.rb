# frozen_string_literal: true

module Elevenlabs
  module Types
    class EnvironmentResponse < ::Elevenlabs::Internal::Types::Model
      # Name of the environment, e.g. 'staging'.
      field :name, -> { String }, optional: false, nullable: false
      # When the environment was created or one of its values last changed. Unset when neither is known.
      field :updated_at_unix_secs, -> { Integer }, optional: true, nullable: true
      # Unset for 'production' and when the creator is not known.
      field :created_by_user_id, -> { String }, optional: true, nullable: true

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
