# frozen_string_literal: true

module Elevenlabs
  module Types
    # A file or web page the receptionists learn from.
    class ReceptionKnowledgeSource < ::Elevenlabs::Internal::Types::Model
      # Type of knowledge source.
      field :source_type, -> { ::Elevenlabs::Types::KnowledgeSourceType }, optional: true, nullable: false
      # The page or site URL for 'url' sources.
      field :source_url, -> { String }, optional: true, nullable: true
      # When the URL was last read, as a Unix timestamp in seconds.
      field :last_scraped_at_unix, -> { Integer }, optional: true, nullable: true
      # The uploaded file's name for 'file' sources; empty for URLs.
      field :original_filename, -> { String }, optional: true, nullable: false
      # The uploaded file's MIME type; empty for URLs.
      field :content_type, -> { String }, optional: true, nullable: false
      # The uploaded file's size in bytes; 0 for URLs.
      field :file_size_bytes, -> { Integer }, optional: true, nullable: false
      # Processing status for knowledge sources.
      #
      # - `processing`: the file or site is being read.
      # - `ready`: done; the results are available.
      # - `error`: it failed and can be retried.
      #
      # See `progress` for detail.
      field :status, -> { ::Elevenlabs::Types::KnowledgeSourceStatus }, optional: true, nullable: false
      # Why processing failed, when status is 'error'.
      field :error_message, -> { String }, optional: true, nullable: true
      # Machine-readable cause of the failure, when status is 'error'.
      field :failure_reason, -> { ::Elevenlabs::Types::IngestFailure }, optional: true, nullable: true
      # Whether the whole site was crawled rather than the single page at source_url.
      field :crawl_entire_site, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # How many pages were read for 'url' sources.
      field :scraped_pages_count, -> { Integer }, optional: true, nullable: false
      # A short plain-text preview of the content.
      field :content_preview, -> { String }, optional: true, nullable: true
      # When processing started, as a Unix timestamp in seconds.
      field :processing_started_at_unix, -> { Integer }, optional: true, nullable: true
      # The knowledge source's ID.
      field :id, -> { String }, optional: false, nullable: false
      # Unix timestamp (seconds since epoch)
      field :created_at_unix, -> { Integer }, optional: true, nullable: false
      # Unix timestamp (seconds since epoch)
      field :updated_at_unix, -> { Integer }, optional: true, nullable: false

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
