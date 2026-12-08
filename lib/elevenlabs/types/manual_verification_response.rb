# frozen_string_literal: true

module Elevenlabs
  module Types
    class ManualVerificationResponse < ::Elevenlabs::Internal::Types::Model
      # The extra text of the manual verification.
      field :extra_text, -> { String }, optional: false, nullable: false
      # The date of the manual verification in Unix time.
      field :request_time_unix, -> { Integer }, optional: false, nullable: false
      # The files of the manual verification.
      field :files, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ManualVerificationFileResponse] }, optional: false, nullable: false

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
