# frozen_string_literal: true

module Elevenlabs
  module Types
    class WidgetConfigResponse < ::Elevenlabs::Internal::Types::Model
      field :variant, -> { ::Elevenlabs::Types::EmbedVariant }, optional: true, nullable: false
      field :placement, -> { ::Elevenlabs::Types::WidgetPlacement }, optional: true, nullable: false
      field :expandable, -> { ::Elevenlabs::Types::WidgetExpandable }, optional: true, nullable: false
      # The avatar of the widget
      field :avatar, -> { ::Elevenlabs::Types::WidgetConfigResponseAvatar }, optional: true, nullable: false
      field :feedback_mode, -> { ::Elevenlabs::Types::WidgetFeedbackMode }, optional: true, nullable: false
      # Configuration for feedback collected at the end of the conversation
      field :end_feedback, -> { ::Elevenlabs::Types::WidgetEndFeedbackConfig }, optional: true, nullable: false
      # The background color of the widget
      field :bg_color, -> { String }, optional: true, nullable: false
      # The text color of the widget
      field :text_color, -> { String }, optional: true, nullable: false
      # The button color of the widget
      field :btn_color, -> { String }, optional: true, nullable: false
      # The button text color of the widget
      field :btn_text_color, -> { String }, optional: true, nullable: false
      # The border color of the widget
      field :border_color, -> { String }, optional: true, nullable: false
      # The focus color of the widget
      field :focus_color, -> { String }, optional: true, nullable: false
      # The border radius of the widget
      field :border_radius, -> { Integer }, optional: true, nullable: true
      # The button radius of the widget
      field :btn_radius, -> { Integer }, optional: true, nullable: true
      # The action text of the widget
      field :action_text, -> { String }, optional: true, nullable: true
      # The start call text of the widget
      field :start_call_text, -> { String }, optional: true, nullable: true
      # The end call text of the widget
      field :end_call_text, -> { String }, optional: true, nullable: true
      # The expand text of the widget
      field :expand_text, -> { String }, optional: true, nullable: true
      # The text to display when the agent is listening
      field :listening_text, -> { String }, optional: true, nullable: true
      # The text to display when the agent is speaking
      field :speaking_text, -> { String }, optional: true, nullable: true
      # The text to display when sharing
      field :shareable_page_text, -> { String }, optional: true, nullable: true
      # Whether to show terms and conditions on the shareable page
      field :shareable_page_show_terms, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The text to display for terms and conditions
      field :terms_text, -> { String }, optional: true, nullable: true
      # The HTML to display for terms and conditions
      field :terms_html, -> { String }, optional: true, nullable: true
      # The key to display for terms and conditions
      field :terms_key, -> { String }, optional: true, nullable: true
      # Whether to show the avatar when the widget is collapsed
      field :show_avatar_when_collapsed, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      # Whether to disable the banner
      field :disable_banner, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # The override link for the widget
      field :override_link, -> { String }, optional: true, nullable: true
      # List of allowed hostnames for clickable markdown links. Use { hostname: '*' } to allow any domain. Empty means no links are allowed.
      field :markdown_link_allowed_hosts, -> { ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AllowlistItem] }, optional: true, nullable: false
      # Whether to automatically include www. variants of allowed hosts
      field :markdown_link_include_www, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to allow http:// in addition to https:// for allowed hosts
      field :markdown_link_allow_http, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to enable mic muting
      field :mic_muting_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the widget should show the conversation transcript as it goes on
      field :transcript_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the user should be able to send text messages
      field :text_input_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to enable the conversation mode toggle in the widget
      field :conversation_mode_toggle_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the widget should be expanded by default
      field :default_expanded, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the widget should always be expanded
      field :always_expanded, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the widget can be dismissed by the user
      field :dismissible, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :start_collapsed, -> { ::Elevenlabs::Types::WidgetStartCollapsed }, optional: true, nullable: false
      # Whether to show agent working/done/error status during tool use
      field :show_agent_status, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to show the conversation ID after disconnection.
      field :show_conversation_id, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to strip audio markup from messages.
      field :strip_audio_tags, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Theme for code block syntax highlighting. Defaults to auto-detection by the widget when not set.
      field :syntax_highlight_theme, -> { ::Elevenlabs::Types::WidgetConfigResponseSyntaxHighlightTheme }, optional: true, nullable: true
      field :text_contents, -> { ::Elevenlabs::Types::WidgetTextContents }, optional: true, nullable: false
      field :styles, -> { ::Elevenlabs::Types::WidgetStyles }, optional: true, nullable: false
      # Whether to show the resize button
      field :show_resize_button, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether to ask the user to confirm before ending a chat or call
      field :end_confirmation_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the widget opens fullscreen on mobile
      field :mobile_fullscreen, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether voice call transcripts are revealed as the agent speaks
      field :transcript_speech_sync_enabled, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :layout, -> { ::Elevenlabs::Types::WidgetLayout }, optional: true, nullable: false
      field :language, -> { String }, optional: false, nullable: false
      field :supported_language_overrides, -> { ::Elevenlabs::Internal::Types::Array[String] }, optional: true, nullable: true
      # Language presets for the widget
      field :language_presets, -> { ::Elevenlabs::Internal::Types::Hash[String, ::Elevenlabs::Types::WidgetLanguagePresetResponse] }, optional: true, nullable: false
      # Whether the agent uses text-only mode
      field :text_only, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      # Whether the agent can be switched to text-only mode
      field :supports_text_only, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: false
      field :first_message, -> { String }, optional: true, nullable: true
      # Whether to use WebRTC for conversation connections
      field :use_rtc, -> { ::Elevenlabs::Internal::Types::Boolean }, optional: true, nullable: true
      field :file_input_config, -> { ::Elevenlabs::Types::FileInputConfig }, optional: true, nullable: false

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
