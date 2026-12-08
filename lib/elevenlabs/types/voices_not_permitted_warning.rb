# frozen_string_literal: true

module Elevenlabs
  module Types
    class VoicesNotPermittedWarning < ::Elevenlabs::Internal::Types::Model
      # Identifies this warning; branch on it to read the other fields.
      field :type, -> { ::Elevenlabs::Types::VoicesNotPermittedWarningType }, optional: false, nullable: false
      # Speakers whose voices were not permitted for cloning. The dub used a replacement voice for each of them; all other speakers are unaffected.
      field :speaker_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Human-readable description of the warning, for display. The wording may change at any time, so we recommend branching on `type` instead.
      field :message, -> { String }, optional: false, nullable: false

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
