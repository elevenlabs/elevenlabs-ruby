# frozen_string_literal: true

module Elevenlabs
  module Types
    class ResellerWorkspacesResponse < ::Elevenlabs::Internal::Types::Model
      field :workspaces, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ResellerWorkspaceSummary] }, optional: false, nullable: false
      # Workspaces matching the search, across every page.
      field :total, -> { Integer }, optional: false, nullable: false
      field :next_cursor, -> { String }, optional: true, nullable: true
      field :has_more, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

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
