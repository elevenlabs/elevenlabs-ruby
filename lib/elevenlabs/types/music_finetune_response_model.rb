# frozen_string_literal: true

module Elevenlabs
  module Types
    class MusicFinetuneResponseModel < ::Elevenlabs::Internal::Types::Model
      # Unique identifier of the finetune.
      field :id, -> { String }, optional: false, nullable: false
      # Name of the finetune.
      field :name, -> { String }, optional: false, nullable: false
      # Tags associated with the finetune.
      field :tags, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: false, nullable: false
      # Primary musical genre of the finetune.
      field :primary_genre, -> { String }, optional: true, nullable: true
      # The base music model the finetune was trained on.
      field :model_id, -> { String }, optional: false, nullable: false
      # When the finetune was created (UTC).
      field :created_at, -> { String }, optional: false, nullable: false
      field :visibility, -> { ::Elevenlabs::Types::FinetuneVisibility }, optional: false, nullable: false
      field :created_by, -> { ::Elevenlabs::Types::FinetuneCreatedBy }, optional: false, nullable: false
      field :status, -> { ::Elevenlabs::Types::MusicFinetuneStatus }, optional: false, nullable: false
      # Training progress from 0.0 to 1.0.
      field :training_progress, -> { Float }, optional: false, nullable: false
      # Reason the finetune failed or was blocked, if applicable.
      field :failure_reason, -> { ::Elevenlabs::Types::MusicFinetuneFailureReason }, optional: true, nullable: true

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
