# frozen_string_literal: true

module Elevenlabs
  module Types
    # One page of the templates the caller can run, most recently updated first.
    class TemplateListResponse < ::Elevenlabs::Internal::Types::Model
      # The templates on this page, most recently updated first. A page can hold fewer than `page_size` templates, or none at all, because templates you cannot run are filtered out after the page is read — keep paging while `has_more` is true.
      field :templates, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::TemplateSummary] }, optional: false, nullable: false
      # Pass as `cursor` to fetch the next page. `null` when there is no further page.
      field :next_cursor, -> { String }, optional: false, nullable: true
      # Whether more templates exist beyond this page.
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
