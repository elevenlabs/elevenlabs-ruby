# frozen_string_literal: true

module Elevenlabs
  module Types
    class ProjectExtendedResponse < ::Elevenlabs::Internal::Types::Model
      # The ID of the project.
      field :project_id, -> { String }, optional: false, nullable: false
      # The name of the project.
      field :name, -> { String }, optional: false, nullable: false
      # The creation date of the project.
      field :create_date_unix, -> { Integer }, optional: false, nullable: false
      # The user ID who created the project.
      field :created_by_user_id, -> { String }, optional: false, nullable: true
      # The default title project voice reference ID.
      field :default_title_voice_ref_id, -> { String }, optional: false, nullable: false
      # The default paragraph project voice reference ID.
      field :default_paragraph_voice_ref_id, -> { String }, optional: false, nullable: false
      # The default model ID.
      field :default_model_id, -> { String }, optional: false, nullable: false
      # The last conversion date of the project.
      field :last_conversion_date_unix, -> { Integer }, optional: true, nullable: true
      # Whether the project can be downloaded.
      field :can_be_downloaded, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The title of the project.
      field :title, -> { String }, optional: true, nullable: true
      # The author of the project.
      field :author, -> { String }, optional: true, nullable: true
      # The description of the project.
      field :description, -> { String }, optional: true, nullable: true
      # List of genres of the project.
      field :genres, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # The cover image URL of the project.
      field :cover_image_url, -> { String }, optional: true, nullable: true
      # The target audience of the project.
      field :target_audience, -> { ::Elevenlabs::Types::ProjectExtendedResponseTargetAudience }, optional: true, nullable: true
      # Two-letter language code (ISO 639-1) of the language of the project.
      field :language, -> { String }, optional: true, nullable: true
      # The content type of the project, e.g. 'Novel' or 'Short Story'
      field :content_type, -> { String }, optional: true, nullable: true
      # The original publication date of the project.
      field :original_publication_date, -> { String }, optional: true, nullable: true
      # Whether the project contains mature content.
      field :mature_content, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # The ISBN number of the project.
      field :isbn_number, -> { String }, optional: true, nullable: true
      # Whether the project uses volume normalization.
      field :volume_normalization, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The state of the project.
      field :state, -> { ::Elevenlabs::Types::ProjectState }, optional: false, nullable: false
      # The access level of the project.
      field :access_level, -> { ::Elevenlabs::Types::ProjectExtendedResponseAccessLevel }, optional: false, nullable: false
      # Whether the project is fiction.
      field :fiction, -> { ::Elevenlabs::Types::ProjectExtendedResponseFiction }, optional: true, nullable: true
      # Whether quality check is enabled for this project.
      field :quality_check_on, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # Whether quality check is enabled on the project when bulk converting.
      field :quality_check_on_when_bulk_convert, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: false, nullable: false
      # The creation meta of the project.
      field :creation_meta, -> { ::Elevenlabs::Types::ProjectCreationMetaResponseModel }, optional: true, nullable: false
      # The source type of the project.
      field :source_type, -> { ::Elevenlabs::Types::ProjectExtendedResponseSourceType }, optional: true, nullable: true
      # Whether chapters are enabled for the project.
      field :chapters_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Whether captions are enabled for the project.
      field :captions_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Global styling to be applied to all captions
      field :caption_style, -> { ::Elevenlabs::Types::CaptionStyleModel }, optional: true, nullable: false
      # Styling changes that have been made to the provided templates
      field :caption_style_template_overrides, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::CaptionStyleModel] }, optional: true, nullable: true
      # The public share ID of the project.
      field :public_share_id, -> { String }, optional: true, nullable: true
      # The aspect ratio of the project.
      field :aspect_ratio, -> { ::Elevenlabs::Types::ProjectExtendedResponseAspectRatio }, optional: true, nullable: true
      # Agent-related settings for the project
      field :agent_settings, -> { ::Elevenlabs::Types::StudioAgentSettingsModel }, optional: true, nullable: false
      field :quality_preset, -> { ::Elevenlabs::Types::QualityPresetType }, optional: false, nullable: false
      # List of chapters of the project and their metadata.
      field :chapters, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ChapterResponse] }, optional: false, nullable: false
      # List of pronunciation dictionary versions of the project and their metadata.
      field :pronunciation_dictionary_versions, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PronunciationDictionaryVersionResponseModel] }, optional: false, nullable: false
      # List of pronunciation dictionary locators.
      field :pronunciation_dictionary_locators, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::PronunciationDictionaryLocatorResponseModel] }, optional: false, nullable: false
      # Whether text normalization is applied to the project.
      field :apply_text_normalization, -> { ::Elevenlabs::Types::ProjectExtendedResponseApplyTextNormalization }, optional: false, nullable: false
      # Experimental features for the project.
      field :experimental, -> { Object }, optional: true, nullable: false
      # List of uploaded assets e.g. videos, audios.
      field :assets, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ProjectExtendedResponseAssetsItem] }, optional: false, nullable: false
      # List of configured project voices.
      field :voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::ProjectVoiceResponseModel] }, optional: false, nullable: false
      # List of voices used by the project.
      field :base_voices, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::Voice] }, optional: true, nullable: true
      # The ElevenReader data if the book was published.
      field :publishing_read, -> { ::Elevenlabs::Types::DirectPublishingReadResponseModel }, optional: true, nullable: true
      # The default title voice ID.
      field :default_title_voice_id, -> { String }, optional: true, nullable: false
      # The default paragraph voice ID.
      field :default_paragraph_voice_id, -> { String }, optional: true, nullable: false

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
