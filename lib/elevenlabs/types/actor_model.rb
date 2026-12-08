# frozen_string_literal: true

module Elevenlabs
  module Types
    # OCSF Actor object - describes the entity that performed the action.
    #
    # Spec: https://schema.ocsf.io/1.6.0/objects/actor
    class ActorModel < ::Elevenlabs::Internal::Types::Model
      # OCSF User object.
      #
      # Spec: https://schema.ocsf.io/1.6.0/objects/user
      field :user, -> { ::Elevenlabs::Types::UserModel }, optional: false, nullable: false
      # Client application or service name
      field :app_name, -> { String }, optional: true, nullable: true
      # Client application unique identifier
      field :app_uid, -> { String }, optional: true, nullable: true
      # Session information
      field :session, -> { Object }, optional: true, nullable: true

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
