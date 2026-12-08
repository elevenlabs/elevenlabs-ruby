# frozen_string_literal: true

module Elevenlabs
  module Types
    class SpeechHistoryItemResponse < ::Elevenlabs::Internal::Types::Model
      # The ID of the history item.
      field :history_item_id, -> { String }, optional: false, nullable: false
      # The ID of the request.
      field :request_id, -> { String }, optional: true, nullable: true
      # The ID of the voice used.
      field :voice_id, -> { String }, optional: true, nullable: true
      # The ID of the model.
      field :model_id, -> { String }, optional: true, nullable: true
      # The name of the voice.
      field :voice_name, -> { String }, optional: true, nullable: true
      # The category of the voice. Either 'premade', 'cloned', 'generated' or 'professional'.
      field :voice_category, -> { ::Elevenlabs::Types::SpeechHistoryItemResponseVoiceCategory }, optional: true, nullable: true
      # The text used to generate the audio item.
      field :text, -> { String }, optional: true, nullable: true
      # Unix timestamp of when the item was created.
      field :date_unix, -> { Integer }, optional: false, nullable: false
      # The character count change from.
      field :character_count_change_from, -> { Integer }, optional: false, nullable: false
      # The character count change to.
      field :character_count_change_to, -> { Integer }, optional: false, nullable: false
      # The content type of the generated item.
      field :content_type, -> { String }, optional: false, nullable: false
      field :state, -> { Object }, optional: false, nullable: false
      # The settings of the history item.
      field :settings, -> { Object }, optional: true, nullable: true
      # The ID of the share link.
      field :share_link_id, -> { String }, optional: true, nullable: true
      # The source of the history item. Either TTS (text to speech), STS (speech to text), AN (audio native), Projects, Dubbing, PlayAPI, PD (pronunciation dictionary) or ConvAI (Agents Platform).
      field :source, -> { ::Elevenlabs::Types::SpeechHistoryItemResponseSource }, optional: true, nullable: true
      # The alignments of the history item.
      field :alignments, -> { ::Elevenlabs::Types::HistoryAlignmentsResponseModel }, optional: true, nullable: true
      # The dialogue (voice and text pairs) used to generate the audio item. If this is set then the top level `text` and `voice_id` fields will be empty.
      field :dialogue, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::DialogueInputResponseModel] }, optional: true, nullable: true
      # The output format the audio was originally generated in.
      field :output_format, -> { String }, optional: true, nullable: true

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
