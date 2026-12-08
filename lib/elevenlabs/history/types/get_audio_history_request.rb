# frozen_string_literal: true

module Elevenlabs
  module History
    module Types
      class GetAudioHistoryRequest < ::Elevenlabs::Internal::Types::Model
        # ID of the history item to be used. You can use the [Get generated items](/docs/api-reference/history/list) endpoint to retrieve a list of history items.
        field :history_item_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
