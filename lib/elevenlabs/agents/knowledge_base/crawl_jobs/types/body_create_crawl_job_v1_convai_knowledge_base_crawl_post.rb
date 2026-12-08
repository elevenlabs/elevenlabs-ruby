# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module CrawlJobs
        module Types
          class BodyCreateCrawlJobV1ConvaiKnowledgeBaseCrawlPost < ::Elevenlabs::Internal::Types::Model
            # URL to a page of documentation that the agent will have access to in order to interact with users.
            field :url, -> { String }, optional: false, nullable: false
            # Deprecated - this field is a no-op and will be removed in a future version.
            field :max_depth, -> { Integer }, optional: true, nullable: false
            # Maximum number of pages to crawl (1-10,000), defaults to 1000.
            field :max_pages, -> { Integer }, optional: true, nullable: false
            # If set, only URLs that match this pattern are included.
            field :pattern, -> { String }, optional: true, nullable: true
            # If set, URLs that match any of these patterns are skipped, even if they match `pattern`.
            field :exclude_patterns, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
            # List of URLs to crawl from sitemap (optional, overrides automatic URL discovery).
            field :sitemap_urls, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
            # If set, the created document or folder will be placed inside the given folder.
            field :parent_folder_id, -> { String }, optional: true, nullable: true
            # Whether to enable auto-sync for this URL document.
            field :enable_auto_sync, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
            # Whether to automatically remove the document if the URL becomes unavailable. Only applicable when auto-sync is enabled.
            field :auto_remove, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
            # Automatically discover and add new pages during auto-sync: pages linked from already-crawled pages for website crawls, or new sitemap entries matching `pattern` and `exclude_patterns` for sitemap crawls. Requires enable_auto_sync=true.
            field :auto_discover, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
            # Minimum frequency (in days) at which the underlying eligible documents are refreshed. The actual interval may be shorter, never longer. Defaults to 7, tightened to the parent folder's frequency if that is stricter. Only applicable when auto-sync is enabled.
            field :minimum_frequency_days, -> { Integer }, optional: true, nullable: true

            def validate!
              ::Elevenlabs::Validator.validate_integer!(max_pages, 'max_pages', min: 1, max: 10_000)
              ::Elevenlabs::Validator.validate_string!(pattern, 'pattern', max_length: 2048)
              ::Elevenlabs::Validator.validate_array!(exclude_patterns, 'exclude_patterns', max_items: 50)
              ::Elevenlabs::Validator.validate_array!(sitemap_urls, 'sitemap_urls', max_items: 10_000)
              ::Elevenlabs::Validator.validate_integer!(minimum_frequency_days, 'minimum_frequency_days', min: 1, max: 180)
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
end
