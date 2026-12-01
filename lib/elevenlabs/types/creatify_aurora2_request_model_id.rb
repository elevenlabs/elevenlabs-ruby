# frozen_string_literal: true

module Elevenlabs
  module Types
    module CreatifyAurora2RequestModelID
      extend ::Elevenlabs::Internal::Types::Enum

      CREATIFY_AURORA_2 = :'creatify-aurora-2'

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
