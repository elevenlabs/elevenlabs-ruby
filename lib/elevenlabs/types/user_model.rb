# frozen_string_literal: true

module Elevenlabs
  module Types
    # OCSF User object.
    #
    # Spec: https://schema.ocsf.io/1.6.0/objects/user
    class UserModel < ::Elevenlabs::Internal::Types::Model
      # Username
      field :name, -> { String }, optional: true, nullable: true
      # Unique user identifier
      field :uid, -> { String }, optional: true, nullable: true
      # OCSF User type IDs.
      #
      # Spec: https://schema.ocsf.io/1.6.0/objects/user
      field :type_id, -> { ::Elevenlabs::Types::UserTypeID }, optional: true, nullable: false
      # Account type description
      field :type, -> { String }, optional: true, nullable: true
      # User email address
      field :email_addr, -> { String }, optional: true, nullable: true
      # Full name of the user
      field :full_name, -> { String }, optional: true, nullable: true
      # User's domain
      field :domain, -> { String }, optional: true, nullable: true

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
