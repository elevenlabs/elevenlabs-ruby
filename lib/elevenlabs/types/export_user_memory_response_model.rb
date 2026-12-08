# frozen_string_literal: true

module Elevenlabs
  module Types
    class ExportUserMemoryResponseModel < ::Elevenlabs::Internal::Types::Model
      # ID of the agent whose memory was exported.
      field :agent_id, -> { String }, optional: false, nullable: false
      # ID of the end user the export is about.
      field :user_id, -> { String }, optional: false, nullable: false
      # When the export was taken.
      field :exported_at_unix_secs, -> { Integer }, optional: false, nullable: false
      # Everything the agent remembers about the user, by who or what it is about, the user first. Includes what is no longer believed.
      field :entities, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::RenderedUserMemoryEntity] }, optional: false, nullable: false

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
