# frozen_string_literal: true

module Elevenlabs
  module Types
    module ExternalSyncProvider
      extend ::Elevenlabs::Internal::Types::Enum

      GOOGLE_DRIVE = :google_drive
      SHAREPOINT = :sharepoint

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
