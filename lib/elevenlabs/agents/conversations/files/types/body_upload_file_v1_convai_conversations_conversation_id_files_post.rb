# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Files
        module Types
          class BodyUploadFileV1ConvaiConversationsConversationIDFilesPost < ::Elevenlabs::Internal::Types::Model
            field :conversation_id, -> { String }, optional: false, nullable: false
            # Image, PDF, or text file to upload
            field :file, -> { String }, optional: false, nullable: false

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
end
