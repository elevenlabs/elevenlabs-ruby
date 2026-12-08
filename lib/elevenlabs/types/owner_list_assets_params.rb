# frozen_string_literal: true

module Elevenlabs
  module Types
    # Every owner-editable field, available hours included.
    class OwnerListAssetsParams < ::Elevenlabs::Internal::Types::Model
      field :list_kwargs, -> { Object }, optional: true, nullable: false
      field :smb_tool_type, -> { ::Elevenlabs::Types::OwnerListAssetsParamsSmbToolType }, optional: true, nullable: false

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
