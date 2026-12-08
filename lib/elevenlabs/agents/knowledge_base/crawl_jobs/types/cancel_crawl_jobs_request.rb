# frozen_string_literal: true

module Elevenlabs
  module Agents
    module KnowledgeBase
      module CrawlJobs
        module Types
          class CancelCrawlJobsRequest < ::Elevenlabs::Internal::Types::Model
            # The id of the crawl job to retrieve
            field :crawl_job_id, -> { String }, optional: false, nullable: false
          end
        end
      end
    end
  end
end
