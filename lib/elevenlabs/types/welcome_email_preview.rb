# frozen_string_literal: true

module Elevenlabs
  module Types
    # What the dashboard preview needs besides the copy, worked out as the send would.
    class WelcomeEmailPreview < ::Elevenlabs::Internal::Types::Model
      field :brand_values, -> { ::Elevenlabs::Internal::Types::Hash[String, String] }, optional: false, nullable: false
      field :from_line, -> { String }, optional: false, nullable: false
      field :product_name, -> { String }, optional: false, nullable: false
      field :logo_url, -> { String }, optional: false, nullable: true
      field :brand_color, -> { String }, optional: false, nullable: false
      field :button_text_color, -> { String }, optional: false, nullable: false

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
