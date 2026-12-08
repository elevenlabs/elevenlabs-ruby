# frozen_string_literal: true

module Elevenlabs
  module Types
    class ReceptionTeamMemberResponse < ::Elevenlabs::Internal::Types::Model
      # The member's user ID.
      field :user_id, -> { String }, optional: false, nullable: false
      # The member's email address.
      field :email, -> { String }, optional: false, nullable: false
      # The member's first name, if set.
      field :first_name, -> { String }, optional: true, nullable: true
      # Whether the member owns the workspace.
      field :is_owner, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether the member is a workspace admin.
      field :is_admin, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # URL of the member's profile picture, if set.
      field :picture_url, -> { String }, optional: true, nullable: true
      # Whether the member's access to the workspace is suspended.
      field :is_suspended, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
