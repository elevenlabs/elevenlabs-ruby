# frozen_string_literal: true

module Elevenlabs
  module Types
    class FileInputConfigWorkflowOverride < ::Elevenlabs::Internal::Types::Model
      # When enabled, users may attach images, PDFs, or text files in chat when the LLM supports multimodal input.
      field :enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Number of most-recent files kept in memory during a conversation. Older files are summarized and their bytes freed.
      field :max_files_in_memory, -> { Integer }, optional: true, nullable: true
      # Total files a user can upload in one conversation. Uploads are billed per file. Use -1 for no limit, or a value >= max_files_in_memory.
      field :max_files_per_conversation, -> { Integer }, optional: true, nullable: true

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
