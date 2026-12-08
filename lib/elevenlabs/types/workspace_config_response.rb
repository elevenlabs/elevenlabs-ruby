# frozen_string_literal: true

module Elevenlabs
  module Types
    class WorkspaceConfigResponse < ::Elevenlabs::Internal::Types::Model
      # Increases with every replacement; send it as `expected_version`.
      field :version, -> { Integer }, optional: false, nullable: false
      field :config, -> { ::Elevenlabs::Types::CampaignConfigOutput }, optional: false, nullable: false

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
