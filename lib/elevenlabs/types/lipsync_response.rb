# frozen_string_literal: true

module Elevenlabs
  module Types
    class LipsyncResponse < ::Elevenlabs::Internal::Types::Model
      # Unique identifier of the lipsync job.
      field :lipsync_id, -> { String }, optional: false, nullable: false
      # `preparing` while the media is fetched and prepared, `queued` while it waits for a lipsync worker, `processing` while it is lipsynced, `completed` once the lipsynced video is ready, `rejected` when the source can't be lipsynced (too long, no audio, unreadable), or `failed`.
      field :status, -> { ::Elevenlabs::Types::LipsyncResponseStatus }, optional: false, nullable: false
      # Identifier of the lipsync model used for the job.
      field :model_id, -> { String }, optional: false, nullable: false
      # The `reference` passed at creation, echoed verbatim.
      field :reference, -> { String }, optional: true, nullable: true
      # Duration of the source video, in seconds; `null` until the video has been processed.
      field :duration_s, -> { Float }, optional: true, nullable: true
      # Signed output URLs; `null` unless `status` is `completed`.
      field :outputs, -> { ::Elevenlabs::Types::LipsyncOutputs }, optional: true, nullable: true
      # Why the job failed; `null` unless `status` is `failed` or `rejected`.
      field :error, -> { ::Elevenlabs::Types::DubbingErrorResponse }, optional: true, nullable: false
      # When the job was created.
      field :created_at, -> { String }, optional: false, nullable: false
      # When the job completed or failed; `null` while it is in progress.
      field :completed_at, -> { String }, optional: true, nullable: true
      # When the job and its output are scheduled for deletion; from then on the job can no longer be fetched. `null` while it is in progress.
      field :expires_at, -> { String }, optional: true, nullable: true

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
