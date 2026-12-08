# frozen_string_literal: true

module Elevenlabs
  module Types
    class WidgetTextContents < ::Elevenlabs::Internal::Types::Model
      # Call to action displayed inside the compact and full variants.
      field :main_label, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the start call button.
      field :start_call, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the start chat button (text only)
      field :start_chat, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the new call button. Displayed when the caller already finished at least one call in order ot start the next one.
      field :new_call, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the button that resumes the conversation.
      field :resume_call, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the end call button.
      field :end_call, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the end chat button.
      field :end_chat, -> { String }, optional: true, nullable: true
      # ARIA label for the mute microphone button.
      field :mute_microphone, -> { String }, optional: true, nullable: true
      # ARIA label for the change language dropdown.
      field :change_language, -> { String }, optional: true, nullable: true
      # ARIA label for the collapse button.
      field :collapse, -> { String }, optional: true, nullable: true
      # ARIA label for the expand button.
      field :expand, -> { String }, optional: true, nullable: true
      # ARIA label for the header button that expands the widget.
      field :expand_widget, -> { String }, optional: true, nullable: true
      # ARIA label for the header button that collapses the widget back to its compact size.
      field :collapse_widget, -> { String }, optional: true, nullable: true
      # ARIA label for the button that hides a dismissible widget.
      field :dismiss, -> { String }, optional: true, nullable: true
      # ARIA label for the launcher button that reopens a dismissed widget.
      field :open_chat, -> { String }, optional: true, nullable: true
      # Text displayed when the user copies a value using the copy button.
      field :copied, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the accept terms button.
      field :accept_terms, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the cancel terms button.
      field :dismiss_terms, -> { String }, optional: true, nullable: true
      # Title displayed in the confirmation dialog before ending a chat.
      field :end_chat_confirmation_title, -> { String }, optional: true, nullable: true
      # Description displayed in the confirmation dialog before ending a chat.
      field :end_chat_confirmation_description, -> { String }, optional: true, nullable: true
      # Title displayed in the confirmation dialog before ending a call.
      field :end_call_confirmation_title, -> { String }, optional: true, nullable: true
      # Description displayed in the confirmation dialog before ending a call.
      field :end_call_confirmation_description, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the button that confirms ending a call.
      field :end_call_confirm, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the button that cancels ending a chat or call.
      field :cancel_end_confirmation, -> { String }, optional: true, nullable: true
      # Status displayed when the agent is listening.
      field :listening_status, -> { String }, optional: true, nullable: true
      # Status displayed when the agent is speaking.
      field :speaking_status, -> { String }, optional: true, nullable: true
      # Status displayed when the agent is connecting.
      field :connecting_status, -> { String }, optional: true, nullable: true
      # Status displayed when the agent is reconnecting.
      field :reconnecting_status, -> { String }, optional: true, nullable: true
      # Status displayed when the agent is chatting (text only)
      field :chatting_status, -> { String }, optional: true, nullable: true
      # Status displayed while waiting in the queue for an available agent.
      field :queue_waiting_status, -> { String }, optional: true, nullable: true
      # Short status displayed while waiting for an available agent.
      field :queue_waiting_status_short, -> { String }, optional: true, nullable: true
      # ARIA label for the text message input.
      field :input_label, -> { String }, optional: true, nullable: true
      # Placeholder text for the text message input.
      field :input_placeholder, -> { String }, optional: true, nullable: true
      # Placeholder text for the text message input (text only)
      field :input_placeholder_text_only, -> { String }, optional: true, nullable: true
      # Placeholder text for the text message input when starting a new conversation (text only)
      field :input_placeholder_new_conversation, -> { String }, optional: true, nullable: true
      # Information message displayed when the user ends the conversation.
      field :user_ended_conversation, -> { String }, optional: true, nullable: true
      # Information message displayed when the agent ends the conversation.
      field :agent_ended_conversation, -> { String }, optional: true, nullable: true
      # Text label used next to the conversation ID.
      field :conversation_id, -> { String }, optional: true, nullable: true
      # Text label used when an error occurs.
      field :error_occurred, -> { String }, optional: true, nullable: true
      # Error message displayed when the queue wait times out.
      field :queue_timed_out, -> { String }, optional: true, nullable: true
      # Text and ARIA label used for the copy ID button.
      field :copy_id, -> { String }, optional: true, nullable: true
      # Text displayed to prompt the user for feedback.
      field :initiate_feedback, -> { String }, optional: true, nullable: true
      # Text displayed to request additional feedback details.
      field :request_follow_up_feedback, -> { String }, optional: true, nullable: true
      # Text displayed to thank the user for providing feedback.
      field :thanks_for_feedback, -> { String }, optional: true, nullable: true
      # Additional text displayed explaining the value of user feedback.
      field :thanks_for_feedback_details, -> { String }, optional: true, nullable: true
      # Placeholder text for the follow-up feedback input field.
      field :follow_up_feedback_placeholder, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the submit button.
      field :submit, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the go back button.
      field :go_back, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the send message button.
      field :send_message, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the switch to text mode button.
      field :text_mode, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the switch to voice mode button.
      field :voice_mode, -> { String }, optional: true, nullable: true
      # Label for the voice option in the conversation mode toggle.
      field :voice_mode_label, -> { String }, optional: true, nullable: true
      # Label for the text option in the conversation mode toggle.
      field :text_mode_label, -> { String }, optional: true, nullable: true
      # Toast notification displayed when switching to text mode.
      field :switched_to_text_mode, -> { String }, optional: true, nullable: true
      # Toast notification displayed when switching to voice mode.
      field :switched_to_voice_mode, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the copy button.
      field :copy, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the download button.
      field :download, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the wrap toggle button.
      field :wrap, -> { String }, optional: true, nullable: true
      # Status text displayed when the agent is processing a tool call.
      field :agent_working, -> { String }, optional: true, nullable: true
      # Status text displayed when the agent finishes processing a tool call.
      field :agent_done, -> { String }, optional: true, nullable: true
      # Status text displayed when the agent encounters an error during a tool call.
      field :agent_error, -> { String }, optional: true, nullable: true
      # Text and ARIA label for the attach file button.
      field :attach_file, -> { String }, optional: true, nullable: true
      # ARIA label for the remove file button.
      field :remove_file, -> { String }, optional: true, nullable: true
      # Error message displayed when a file fails to upload.
      field :file_upload_error, -> { String }, optional: true, nullable: true
      # Error message displayed when an unsupported file type is selected. Followed by the list of accepted types.
      field :file_type_unsupported, -> { String }, optional: true, nullable: true
      # Error message displayed when a file exceeds the maximum size limit.
      field :file_too_large, -> { String }, optional: true, nullable: true
      # Error message displayed when the maximum number of files for a conversation is reached.
      field :file_limit_reached, -> { String }, optional: true, nullable: true
      # Status text displayed while the agent is typing.
      field :typing_indicator, -> { String }, optional: true, nullable: true
      # Status text displayed while the agent is thinking.
      field :thinking_status, -> { String }, optional: true, nullable: true
      # Fallback message displayed when rich content cannot be rendered.
      field :rich_content_unavailable, -> { String }, optional: true, nullable: true
      # ARIA label for the previous button in a rich content carousel.
      field :carousel_previous, -> { String }, optional: true, nullable: true
      # ARIA label for the next button in a rich content carousel.
      field :carousel_next, -> { String }, optional: true, nullable: true
      # Label for the button that scrolls to one new message.
      field :new_message, -> { String }, optional: true, nullable: true
      # Label for the button that scrolls to new messages. Keep the count placeholder from the default, which is replaced with the number of messages.
      field :new_messages, -> { String }, optional: true, nullable: true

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
