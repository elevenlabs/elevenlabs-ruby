# frozen_string_literal: true

module Elevenlabs
  module Types
    class UpdateStateToolSuccessModelInput < ::Elevenlabs::Internal::Types::Model
      field :result_type, -> { ::Elevenlabs::Types::UpdateStateToolSuccessModelInputResultType }, optional: true, nullable: false
      field :status, -> { ::Elevenlabs::Types::UpdateStateToolSuccessModelInputStatus }, optional: true, nullable: false
      field :updates, -> { Object }, optional: true, nullable: false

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
