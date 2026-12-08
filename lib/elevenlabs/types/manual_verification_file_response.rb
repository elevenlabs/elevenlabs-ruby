# frozen_string_literal: true

module Elevenlabs
  module Types
    class ManualVerificationFileResponse < ::Elevenlabs::Internal::Types::Model
      # The ID of the file.
      field :file_id, -> { String }, optional: false, nullable: false
      # The name of the file.
      field :file_name, -> { String }, optional: false, nullable: false
      # The MIME type of the file.
      field :mime_type, -> { String }, optional: false, nullable: false
      # The size of the file in bytes.
      field :size_bytes, -> { Integer }, optional: false, nullable: false
      # The date of the file in Unix time.
      field :upload_date_unix, -> { Integer }, optional: false, nullable: false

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
