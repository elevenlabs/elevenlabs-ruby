# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module CrawlJobs
        module Types
          class ListCrawlJobsRequest < ::Elevenlabs::Internal::Types::Model
            # Ids of additional crawl jobs to retrieve
            field :include_job_ids, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true

            # How many documents to return at maximum. Can not exceed 100, defaults to 30.
            field :page_size, -> { Integer }, optional: true, nullable: true

            # Used for fetching next page. Cursor is returned in the response.
            field :cursor, -> { String }, optional: true, nullable: true
          end
        end
      end
    end
  end
end
