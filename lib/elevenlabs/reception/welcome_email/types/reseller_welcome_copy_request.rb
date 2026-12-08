# frozen_string_literal: true

module Elevenlabs
  module Reception
    module WelcomeEmail
      module Types
        # A partner's welcome copy; subject, heading and button label cannot be blank.
        class ResellerWelcomeCopyRequest < ::Elevenlabs::Internal::Types::Model
          field :language, -> { ::Elevenlabs::Reception::WelcomeEmail::Types::UpdateWelcomeEmailRequestLanguage }, optional: true, nullable: true
          field :details_table, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::BookingDetailRow] }, optional: true, nullable: false
          field :subject, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestSubjectItem] }, optional: true, nullable: false
          field :heading, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestHeadingItem] }, optional: true, nullable: false
          field :greeting, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestGreetingItem] }, optional: true, nullable: false
          field :intro, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestIntroItem] }, optional: true, nullable: false
          field :body, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestBodyItem] }, optional: true, nullable: false
          field :cta_label, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestCtaLabelItem] }, optional: true, nullable: false
          field :closing, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Reception::WelcomeEmail::Types::ResellerWelcomeCopyRequestClosingItem] }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_array!(details_table, 'details_table', max_items: 10)
            ::Elevenlabs::Validator.validate_array!(subject, 'subject', max_items: 50)
            ::Elevenlabs::Validator.validate_array!(heading, 'heading', max_items: 50)
            ::Elevenlabs::Validator.validate_array!(greeting, 'greeting', max_items: 50)
            ::Elevenlabs::Validator.validate_array!(intro, 'intro', max_items: 50)
            ::Elevenlabs::Validator.validate_array!(body, 'body', max_items: 50)
            ::Elevenlabs::Validator.validate_array!(cta_label, 'cta_label', max_items: 50)
            ::Elevenlabs::Validator.validate_array!(closing, 'closing', max_items: 50)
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
