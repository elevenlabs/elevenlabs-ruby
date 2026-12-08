# frozen_string_literal: true

module Elevenlabs
  module Reception
    module EmailBranding
      module Types
        # The email branding fields, each checked alone; the PUT merges them over the stored ones.
        class ResellerEmailBrandingUpdate < ::Elevenlabs::Internal::Types::Model
          field :brand_color, -> { String }, optional: true, nullable: true
          field :button_text_color, -> { String }, optional: true, nullable: true
          field :language, -> { ::Elevenlabs::Reception::EmailBranding::Types::ResellerEmailBrandingUpdateLanguage }, optional: true, nullable: true

          def validate!
            ::Elevenlabs::Validator.validate_string!(brand_color, 'brand_color', pattern: /^#[0-9A-Fa-f]{6}$/)
            ::Elevenlabs::Validator.validate_string!(button_text_color, 'button_text_color', pattern: /^#[0-9A-Fa-f]{6}$/)
          end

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
