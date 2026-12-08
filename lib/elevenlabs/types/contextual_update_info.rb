# frozen_string_literal: true

module Elevenlabs
  module Types
    class ContextualUpdateInfo < ::Elevenlabs::Internal::Types::Model
      # Client-supplied identifier grouping related contextual updates.
      field :context_id, -> { String }, optional: false, nullable: false
      # True when this contextual update has been replaced by a newer update with the same context_id.
      field :is_superseded, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
