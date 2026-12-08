# frozen_string_literal: true

module Elevenlabs
  module Types
    class AddPronunciationDictionaryResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the created pronunciation dictionary.
      field :id, -> { String }, optional: false, nullable: false
      # The name of the created pronunciation dictionary.
      field :name, -> { String }, optional: false, nullable: false
      # The user ID of the creator of the pronunciation dictionary.
      field :created_by, -> { String }, optional: false, nullable: false
      # The creation time of the pronunciation dictionary in Unix timestamp.
      field :creation_time_unix, -> { Integer }, optional: false, nullable: false
      # The ID of the created pronunciation dictionary version.
      field :version_id, -> { String }, optional: false, nullable: false
      # The number of rules in the version of the pronunciation dictionary.
      field :version_rules_num, -> { Integer }, optional: false, nullable: false
      # The description of the pronunciation dictionary.
      field :description, -> { String }, optional: true, nullable: true
      # The permission on the resource of the pronunciation dictionary.
      field :permission_on_resource, -> { ::Elevenlabs::Types::AddPronunciationDictionaryResponseModelPermissionOnResource }, optional: false, nullable: true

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
