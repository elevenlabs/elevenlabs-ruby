# frozen_string_literal: true

module Elevenlabs
  module Types
    class ExportUserMemoryResponseModel < ::Elevenlabs::Internal::Types::Model
      field :agent_id, -> { String }, optional: false, nullable: false
      field :user_id, -> { String }, optional: false, nullable: false
      field :exported_at_unix_secs, -> { Integer }, optional: false, nullable: false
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
