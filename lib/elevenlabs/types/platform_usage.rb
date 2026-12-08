# frozen_string_literal: true

module Elevenlabs
  module Types
    # Per-category breakdown of ``platform_charge`` (the analogue of ``llm_usage``).
    class PlatformUsage < ::Elevenlabs::Internal::Types::Model
      field :category_usage, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::PlatformCategoryUsage] }, optional: true, nullable: false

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
