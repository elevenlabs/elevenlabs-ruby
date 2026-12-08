# frozen_string_literal: true

module Elevenlabs
  module Music
    module Finetunes
      module Types
        class ListFinetunesRequest < ::Elevenlabs::Internal::Types::Model
          # Used for fetching the next page. Cursor is returned in the response.
          field :cursor, -> { String }, optional: true, nullable: true

          # How many finetunes to return. Max 150, default 50.
          field :page_size, -> { Integer }, optional: true, nullable: true

          # Filter by visibility. 'private' returns private finetunes; 'workspace' returns workspace-shared finetunes; 'public' returns public finetunes, which are currently ElevenLabs curated finetunes. Omit to return all accessible finetunes.
          field :visibility, -> { ::Elevenlabs::Types::FinetuneVisibility }, optional: true, nullable: true

          # Filter by creator. 'self' returns finetunes you created; 'workspace' returns finetunes created by workspace teammates; 'elevenlabs' returns ElevenLabs curated finetunes. Omit to return finetunes from all creators.
          field :created_by, -> { ::Elevenlabs::Types::FinetuneCreatedBy }, optional: true, nullable: true

          # Sort by field (created_at or name)
          field :sort, -> { ::Elevenlabs::Music::Finetunes::Types::ListFinetunesRequestSort }, optional: true, nullable: true

          # Sort direction (asc or desc)
          field :sort_direction, -> { ::Elevenlabs::Music::Finetunes::Types::ListFinetunesRequestSortDirection }, optional: true, nullable: true
        end
      end
    end
  end
end
