# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerWelcomeCopy < ::Elevenlabs::Internal::Types::Model
      field :details_table, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::BookingDetailRow] }, optional: true, nullable: false
      field :subject, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopySubjectItem] }, optional: true, nullable: false
      field :heading, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopyHeadingItem] }, optional: true, nullable: false
      field :greeting, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopyGreetingItem] }, optional: true, nullable: false
      field :intro, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopyIntroItem] }, optional: true, nullable: false
      field :body, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopyBodyItem] }, optional: true, nullable: false
      field :cta_label, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopyCtaLabelItem] }, optional: true, nullable: false
      field :closing, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWelcomeCopyClosingItem] }, optional: true, nullable: false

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
