# frozen_string_literal: true

module Elevenlabs
  module Voices
    module Collections
      module Types
        class BodyUpdateVoiceCollectionV1VoicesCollectionsCollectionIDPatch < ::Elevenlabs::Internal::Types::Model
          # Collection ID.
          field :collection_id, -> { String }, optional: false, nullable: false
          # Title of the collection to create/update.
          field :title, -> { String }, optional: true, nullable: true
          # Icon of the collection to create/update.
          field :icon, -> { String }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(title, 'title', max_length: 1000)
            ::Elevenlabs::Validator.validate_string!(icon, 'icon', max_length: 1000)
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
