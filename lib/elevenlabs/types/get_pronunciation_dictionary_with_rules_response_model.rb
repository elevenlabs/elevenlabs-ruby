# frozen_string_literal: true

module Elevenlabs
  module Types
    class GetPronunciationDictionaryWithRulesResponseModel < ::Elevenlabs::Internal::Types::Model
      # The ID of the pronunciation dictionary.
      field :id, -> { String }, optional: false, nullable: false
      # The ID of the latest version of the pronunciation dictionary.
      field :latest_version_id, -> { String }, optional: false, nullable: false
      # The number of rules in the latest version of the pronunciation dictionary.
      field :latest_version_rules_num, -> { Integer }, optional: false, nullable: false
      # The name of the pronunciation dictionary.
      field :name, -> { String }, optional: false, nullable: false
      # The permission on the resource of the pronunciation dictionary.
      field :permission_on_resource, -> { ::Elevenlabs::Types::GetPronunciationDictionaryWithRulesResponseModelPermissionOnResource }, optional: false, nullable: true
      # The user ID of the creator of the pronunciation dictionary.
      field :created_by, -> { String }, optional: false, nullable: false
      # The creation time of the pronunciation dictionary in Unix timestamp.
      field :creation_time_unix, -> { Integer }, optional: false, nullable: false
      # The archive time of the pronunciation dictionary in Unix timestamp.
      field :archived_time_unix, -> { Integer }, optional: true, nullable: true
      # The description of the pronunciation dictionary.
      field :description, -> { String }, optional: true, nullable: true
      # The rules in the latest version of the pronunciation dictionary.
      field :rules, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::GetPronunciationDictionaryWithRulesResponseModelRulesItem] }, optional: false, nullable: false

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
