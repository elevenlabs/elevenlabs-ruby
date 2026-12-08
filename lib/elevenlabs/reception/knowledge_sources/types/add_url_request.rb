# frozen_string_literal: true

module Elevenlabs
  module Reception
    module KnowledgeSources
      module Types
        # A web page or site to learn from.
        class AddURLRequest < ::Elevenlabs::Internal::Types::Model
          # The customer workspace a reseller's API key acts on.
          field :xi_workspace_id, -> { String }, optional: false, nullable: false, api_name: 'xi-workspace-id'
          # The HTTPS page or site to read.
          field :url, -> { String }, optional: false, nullable: false
          # Crawl the whole site instead of only the page at url.
          field :crawl_entire_site, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false

          def validate!
            ::Elevenlabs::Validator.validate_string!(url, 'url', min_length: 1, max_length: 2048)
          end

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
  end
end
