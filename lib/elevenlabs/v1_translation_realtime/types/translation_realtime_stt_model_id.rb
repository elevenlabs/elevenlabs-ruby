# frozen_string_literal: true

module Elevenlabs
  module V1TranslationRealtime
    module Types
      module TranslationRealtimeSttModelID
        extend ::Elevenlabs::Internal::Types::Enum

        SCRIBE_V3_LIVE = :scribe_v3_live
        SCRIBE_V3_LIVE_MEDICAL = :scribe_v3_live_medical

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
