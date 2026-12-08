# frozen_string_literal: true

module Elevenlabs
  module Types
    class OpenAiFunctionTool < ::Elevenlabs::Internal::Types::Model
      field :type, -> { ::Elevenlabs::Types::OpenAiFunctionToolType }, optional: true, nullable: false
      field :name, -> { String }, optional: false, nullable: false
      field :description, -> { String }, optional: true, nullable: false
      field :parameters, -> { Object }, optional: true, nullable: false
      # ElevenLabs extension: seconds to wait for this function's output before the call times out. Between 1 and 120, or -1 to wait indefinitely. Defaults to 20.
      field :response_timeout_secs, -> { Integer }, optional: true, nullable: true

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
