# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module Conversations
      class Client
        def initialize(client:)
          @client = client
        end

        # Get a signed url to start a conversation with an agent with an agent that requires authorization
        #
        # @param agent_id [String] Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
        # @param include_conversation_id [Boolean, nil] Whether to include a conversation_id with the response. If included, the conversation_signature cannot be used again.
        # @param branch_id [String, nil] The ID of the branch to use
        # @param version_id [String, nil] The ID of the version to use
        # @param environment [String, nil] The environment to use for resolving environment variables (e.g. 'production', 'staging'). Defaults to 'production'.
        # @param debug_events_request [Boolean, nil] Whether to enable debug events. Only available for users with editor access to the agent.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ConversationSignedURLResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_signed_url(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['include_conversation_id'] = params[:include_conversation_id] if params.key?(:include_conversation_id)
          query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
          query_params['version_id'] = params[:version_id] if params.key?(:version_id)
          query_params['environment'] = params[:environment] if params.key?(:environment)
          query_params['debug_events_request'] = params[:debug_events_request] if params.key?(:debug_events_request)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/conversation/get-signed-url',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ConversationSignedURLResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get a WebRTC session token for real-time communication.
        #
        # @param agent_id [String] Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
        # @param participant_name [String, nil] Optional custom participant name. If not provided, user ID will be used
        # @param branch_id [String, nil] The ID of the branch to use
        # @param version_id [String, nil] The ID of the version to use
        # @param environment [String, nil] The environment to use for resolving environment variables (e.g. 'production', 'staging'). Defaults to 'production'.
        # @param debug_events_request [Boolean, nil] Whether to enable debug events. Only available for users with editor access to the agent.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::TokenResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_webrtc_token(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['participant_name'] = params[:participant_name] if params.key?(:participant_name)
          query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
          query_params['version_id'] = params[:version_id] if params.key?(:version_id)
          query_params['environment'] = params[:environment] if params.key?(:environment)
          query_params['debug_events_request'] = params[:debug_events_request] if params.key?(:debug_events_request)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/conversation/token',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::TokenResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get all conversations of agents that user owns. With option to restrict to a specific agent.
        #
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param agent_id [String, nil] Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
        # @param visited_agent_ids [Array<String>, nil] Filter conversations where any of these agents participated. Can not exceed 50 values.
        # @param visited_agent_branch_ids [Array<String>, nil] Filter conversations where any of these agent branches participated. Can not exceed 50 values.
        # @param triggered_procedure_ids [Array<String>, nil] Filter conversations where any of these procedures were triggered. Can not exceed 50 values.
        # @param call_successful [String, nil] The result of the success evaluation
        # @param call_start_before_unix [Integer, nil] Unix timestamp (in seconds) to filter conversations up to this start date.
        # @param call_start_after_unix [Integer, nil] Unix timestamp (in seconds) to filter conversations after to this start date.
        # @param call_duration_min_secs [Integer, nil] Minimum call duration in seconds.
        # @param call_duration_max_secs [Integer, nil] Maximum call duration in seconds.
        # @param rating_max [Integer, nil] Maximum overall rating (1-5).
        # @param rating_min [Integer, nil] Minimum overall rating (1-5).
        # @param has_feedback_comment [Boolean, nil] Filter conversations with user feedback comments.
        # @param user_id [String, nil] Filter conversations by the user ID who initiated them.
        # @param evaluation_params [Array<String>, nil] Evaluation filters. Repeat param. Format: criteria_id:result where result is one of success|failure|unknown. Example: eval=value_framing:success
        # @param data_collection_params [Array<String>, nil] Data collection filters. Repeat param. Format: id:op:value where op is one of eq|neq|gt|gte|lt|lte|in. For in, pipe-delimit values. An empty value matches conversations where the field was not collected (id:eq:), and neq with an empty value matches where it was (id:neq:). eq is exact equality. gt|gte|lt|lte require a numeric value.
        # @param dynamic_variable_params [Array<String>, nil] Dynamic variable filters. Repeat param. Format: name:op:value where op is one of eq|neq|gt|gte|lt|lte|in. For in, pipe-delimit values. An empty value matches conversations where the variable was not set (name:eq:), and neq with an empty value matches where it was (name:neq:). eq is exact equality. gt|gte|lt|lte require a numeric value. Names containing ':' cannot be expressed.
        # @param data_collection_filter [String, nil] A single data collection filter, for callers that can only send one scalar value per query param. Same format as data_collection_params (id:op:value); combined with it when both are given.
        # @param dynamic_variable_filter [String, nil] A single dynamic variable filter, for callers that can only send one scalar value per query param. Same format as dynamic_variable_params (name:op:value); combined with it when both are given.
        # @param data_collection_ids [Array<String>, nil] Data collection field IDs to include in each conversation summary. Repeat param. When omitted, data_collection_results is not returned.
        # @param evaluation_criteria_ids [Array<String>, nil] Evaluation criteria IDs to include in each conversation summary. Repeat param. When omitted, evaluation_criteria_results is not returned.
        # @param tool_names [Array<String>, nil] Filter conversations by tool names used during the call.
        # @param tool_names_successful [Array<String>, nil] Filter conversations by tool names that had successful calls.
        # @param tool_names_errored [Array<String>, nil] Filter conversations by tool names that had errored calls.
        # @param tool_ids [Array<String>, nil] Filter conversations by IDs of tools used during the call. Use '__system_<tool_name>' for system tools. Unlike tool_names, distinguishes between tools that share a name.
        # @param tool_ids_successful [Array<String>, nil] Filter conversations by IDs of tools that had successful calls.
        # @param tool_ids_errored [Array<String>, nil] Filter conversations by IDs of tools that had errored calls.
        # @param include_invalid_tool_calls [Boolean, nil] Also match tool calls that never ran.
        # @param main_languages [Array<String>, nil] Filter conversations by detected main language (language code).
        # @param phone_number_ids [Array<String>, nil] Filter conversations by agent phone number IDs.
        # @param whatsapp_phone_number_ids [Array<String>, nil] Filter conversations by agent WhatsApp number IDs.
        # @param page_size [Integer, nil] How many conversations to return at maximum. Can not exceed 100, defaults to 30.
        # @param summary_mode [String, nil] Whether to include transcript summaries in the response.
        # @param search [String, nil] Full-text or fuzzy search over transcript messages
        # @param conversation_initiation_source [String, nil]
        # @param text_only [Boolean, nil]
        # @param conversation_product_type [String, nil] Restrict results to a single conversation product surface.
        # @param branch_id [String, nil] Filter conversations by branch ID.
        # @param version_id [String, nil] Filter conversations by version ID.
        # @param parent_conversation_id [String, nil] Filter conversations by parent conversation ID for subagent conversations.
        # @param topic_ids [Array<String>, nil] Filter conversations by topic IDs assigned during topic discovery.
        # @param exclude_statuses [Array<String>, nil] Exclude conversations with the given statuses. Useful for hiding in-progress / processing conversations from list views.
        # @param tag_ids [Array<String>, nil] Filter conversations by conversation tag IDs assigned via the conversation-tags endpoints.
        # @param workflow_node_entered_id [String, nil] Filter conversations to only those that entered the given node.
        # @param termination_reasons [Array<String>, nil] Filter conversations by their stored termination_reason (metadata.termination_reason). Repeat param to match any of several.
        # @param guardrail_types [Array<String>, nil] Filter to conversations where a guardrail of any of these types triggered (metadata.triggered_guardrails.guardrail_type). Repeat param to match any of several.
        # @param custom_guardrail_names [Array<String>, nil] Filter to conversations where a custom guardrail with any of these names triggered (metadata.triggered_guardrails.guardrail_name). Only custom guardrails carry a name. Repeat param to match any of several.
        # @param sort_direction [String, nil] The direction to sort conversations by call start time. Defaults to descending (newest first).
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetConversationsPageResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['visited_agent_ids'] = params[:visited_agent_ids] if params.key?(:visited_agent_ids)
          query_params['visited_agent_branch_ids'] = params[:visited_agent_branch_ids] if params.key?(:visited_agent_branch_ids)
          query_params['triggered_procedure_ids'] = params[:triggered_procedure_ids] if params.key?(:triggered_procedure_ids)
          query_params['call_successful'] = params[:call_successful] if params.key?(:call_successful)
          query_params['call_start_before_unix'] = params[:call_start_before_unix] if params.key?(:call_start_before_unix)
          query_params['call_start_after_unix'] = params[:call_start_after_unix] if params.key?(:call_start_after_unix)
          query_params['call_duration_min_secs'] = params[:call_duration_min_secs] if params.key?(:call_duration_min_secs)
          query_params['call_duration_max_secs'] = params[:call_duration_max_secs] if params.key?(:call_duration_max_secs)
          query_params['rating_max'] = params[:rating_max] if params.key?(:rating_max)
          query_params['rating_min'] = params[:rating_min] if params.key?(:rating_min)
          query_params['has_feedback_comment'] = params[:has_feedback_comment] if params.key?(:has_feedback_comment)
          query_params['user_id'] = params[:user_id] if params.key?(:user_id)
          query_params['evaluation_params'] = params[:evaluation_params] if params.key?(:evaluation_params)
          query_params['data_collection_params'] = params[:data_collection_params] if params.key?(:data_collection_params)
          query_params['dynamic_variable_params'] = params[:dynamic_variable_params] if params.key?(:dynamic_variable_params)
          query_params['data_collection_filter'] = params[:data_collection_filter] if params.key?(:data_collection_filter)
          query_params['dynamic_variable_filter'] = params[:dynamic_variable_filter] if params.key?(:dynamic_variable_filter)
          query_params['data_collection_ids'] = params[:data_collection_ids] if params.key?(:data_collection_ids)
          query_params['evaluation_criteria_ids'] = params[:evaluation_criteria_ids] if params.key?(:evaluation_criteria_ids)
          query_params['tool_names'] = params[:tool_names] if params.key?(:tool_names)
          query_params['tool_names_successful'] = params[:tool_names_successful] if params.key?(:tool_names_successful)
          query_params['tool_names_errored'] = params[:tool_names_errored] if params.key?(:tool_names_errored)
          query_params['tool_ids'] = params[:tool_ids] if params.key?(:tool_ids)
          query_params['tool_ids_successful'] = params[:tool_ids_successful] if params.key?(:tool_ids_successful)
          query_params['tool_ids_errored'] = params[:tool_ids_errored] if params.key?(:tool_ids_errored)
          query_params['include_invalid_tool_calls'] = params[:include_invalid_tool_calls] if params.key?(:include_invalid_tool_calls)
          query_params['main_languages'] = params[:main_languages] if params.key?(:main_languages)
          query_params['phone_number_ids'] = params[:phone_number_ids] if params.key?(:phone_number_ids)
          query_params['whatsapp_phone_number_ids'] = params[:whatsapp_phone_number_ids] if params.key?(:whatsapp_phone_number_ids)
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['summary_mode'] = params[:summary_mode] if params.key?(:summary_mode)
          query_params['search'] = params[:search] if params.key?(:search)
          query_params['conversation_initiation_source'] = params[:conversation_initiation_source] if params.key?(:conversation_initiation_source)
          query_params['text_only'] = params[:text_only] if params.key?(:text_only)
          query_params['conversation_product_type'] = params[:conversation_product_type] if params.key?(:conversation_product_type)
          query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
          query_params['version_id'] = params[:version_id] if params.key?(:version_id)
          query_params['parent_conversation_id'] = params[:parent_conversation_id] if params.key?(:parent_conversation_id)
          query_params['topic_ids'] = params[:topic_ids] if params.key?(:topic_ids)
          query_params['exclude_statuses'] = params[:exclude_statuses] if params.key?(:exclude_statuses)
          query_params['tag_ids'] = params[:tag_ids] if params.key?(:tag_ids)
          query_params['workflow_node_entered_id'] = params[:workflow_node_entered_id] if params.key?(:workflow_node_entered_id)
          query_params['termination_reasons'] = params[:termination_reasons] if params.key?(:termination_reasons)
          query_params['guardrail_types'] = params[:guardrail_types] if params.key?(:guardrail_types)
          query_params['custom_guardrail_names'] = params[:custom_guardrail_names] if params.key?(:custom_guardrail_names)
          query_params['sort_direction'] = params[:sort_direction] if params.key?(:sort_direction)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/conversations',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetConversationsPageResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Create a text conversation with an agent. This does not run the agent, and the agent sends no first message. This endpoint is in alpha and may change.
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Conversations::Types::CreateAgentConversationRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::CreateAgentConversationResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::Agents::Conversations::Types::CreateAgentConversationRequest.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/conversations',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::CreateAgentConversationResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Resolve a conversation URL (a Slack message URL or a Zendesk ticket URL) to the deterministic conversation ID for the given agent, then confirm the conversation exists.
        #
        # @param agent_id [String] Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
        # @param reference [String] A Slack message URL or a Zendesk ticket URL.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetConversationResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def resolve(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['reference'] = params[:reference] if params.key?(:reference)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/conversations/resolve',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetConversationResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get the details of a particular conversation
        #
        # @param conversation_id [String] The id of the conversation you're taking the action on.
        # @param format [String, nil] Response format. Defaults to 'json'. Set to 'opentelemetry' for an OTLP-compatible trace payload using the same structure as the post-call webhook.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetConversationResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          query_params = {}
          query_params['format'] = params[:format] if params.key?(:format)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}",
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetConversationResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Delete a particular conversation
        #
        # @param conversation_id [String] The id of the conversation you're taking the action on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Object]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def delete(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'DELETE',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::JSON.parse(body) }
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get a lightweight summary of a conversation: its title, the generated transcript summary, whether the call was successful, and — only when the conversation is short — the plain chat messages. Tool calls, tool results, and contextual updates are omitted so the response stays small. Use this instead of the full conversation endpoint when you only need the gist (e.g. an agent reading many conversations); use GET /v1/convai/conversations/{conversation_id} when you need the full transcript with tool calls and contextual updates.
        #
        # @param conversation_id [String] The id of the conversation you're taking the action on.
        # @param max_messages [Integer, nil] Maximum number of chat message turns to include inline. When the conversation has more than this, the messages are omitted and messages_omitted is set.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetConversationSummaryResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_summary(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          query_params = {}
          query_params['max_messages'] = params[:max_messages] if params.key?(:max_messages)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/summary",
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetConversationSummaryResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get SIP messages associated with a conversation's phone call
        #
        # @param conversation_id [String] The id of the conversation you're taking the action on.
        # @param page_size [Integer, nil]
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetSipLogMessagesResponse]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_sip_messages(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          query_params = {}
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/sip-messages",
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetSipLogMessagesResponse.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Send input to a conversation, and wait until the agent finishes or waits on client tool results. With `background` set to true, the endpoint returns 202 when the server admits the turn. Then stream the turn's events with `Last-Event-ID` set to the `stream_cursor`. This endpoint is in alpha and may change.
        #
        # @param conversation_id [String] The Conversation ID
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Conversations::Types::SendConversationMessageRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ConversationTurn]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def send_message(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          request_body = ::Elevenlabs::Agents::Conversations::Types::SendConversationMessageRequest.new(params.except(:conversation_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/messages",
            body: request_body.to_h.except('conversation_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ConversationTurn.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Send input to a conversation, and stream the events of the request as server-sent events. The last event is `stream_ended`, which has the outcome of the turn. This endpoint is in alpha and may change.
        #
        # @param conversation_id [String] The Conversation ID
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Agents::Conversations::Types::SendConversationMessageStreamRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::StreamEnvelope]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def send_message_stream(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          request_body = ::Elevenlabs::Agents::Conversations::Types::SendConversationMessageStreamRequest.new(params.except(:conversation_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/messages/stream",
            body: request_body.to_h.except('conversation_id'),
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::StreamEnvelope.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get the status and output of a turn. The status comes from the stored transcript, so a turn that failed after the agent started can show as completed. Only the `stream_ended` event has the real outcome. This endpoint is in alpha and may change.
        #
        # @param conversation_id [String] The Conversation ID
        # @param turn_id [String] The Turn ID
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ConversationTurn]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_turn(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          raise ArgumentError, 'missing keyword: :turn_id' if params[:turn_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/turns/#{URI.encode_uri_component(params[:turn_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ConversationTurn.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Stop the latest turn of a conversation, and wait until it ends. The turn then has the `interrupted` status, or its own status if it ended before the stop. If the turn does not end in time, the endpoint returns 202 and `in_progress`. This endpoint is in alpha and may change.
        #
        # @param conversation_id [String] The Conversation ID
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::StopConversationTurnRequest}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ConversationTurn]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def stop_turn(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          request_body = ::Elevenlabs::Types::StopConversationTurnRequest.new(params.except(:conversation_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/stop",
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ConversationTurn.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Stream the events of a turn as server-sent events. Send `Last-Event-ID` to resume after an event. The server keeps events for about an hour. This endpoint is in alpha and may change.
        #
        # @param conversation_id [String] The Conversation ID
        # @param turn_id [String] The Turn ID
        # @param last_event_id [String, nil]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::StreamEnvelope]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def stream_turn_events(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          raise ArgumentError, 'missing keyword: :turn_id' if params[:turn_id].to_s.empty?
          headers = {}
          headers['Last-Event-ID'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:last_event_id]) if params.key?(:last_event_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/turns/#{URI.encode_uri_component(params[:turn_id].to_s)}/events",
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::StreamEnvelope.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        def audio
          @audio ||= Audio::Client.new(client: @client)
        end

        def files
          @files ||= Files::Client.new(client: @client)
        end

        def feedback
          @feedback ||= Feedback::Client.new(client: @client)
        end

        def messages
          @messages ||= Messages::Client.new(client: @client)
        end

        def tags
          @tags ||= Tags::Client.new(client: @client)
        end

        def topics
          @topics ||= Topics::Client.new(client: @client)
        end

        def analysis
          @analysis ||= Analysis::Client.new(client: @client)
        end
      end
    end
  end
end
