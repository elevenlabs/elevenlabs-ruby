# frozen_string_literal: true

module Elevenlabs
  module Types
    module SendAudioChunk
      extend ::Elevenlabs::Internal::Types::Union

      member -> { ::Elevenlabs::Types::InputAudioChunk }
      member -> { ::Elevenlabs::Types::UpdateKeyterms }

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
