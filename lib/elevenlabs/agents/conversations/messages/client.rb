# frozen_string_literal: true

module Elevenlabs
  module Agents
    module Conversations
      module Messages
        class Client
          def initialize(client:)
            @client = client
          end

          # Search through conversation transcript messages by full-text and fuzzy search
          #
          # @param text_query [String] The search query text for full-text and fuzzy matching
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
          # @param exclude_statuses [Array<String>, nil] Exclude conversations with the given statuses. Useful for hiding in-progress / processing conversations from list views.
          # @param termination_reasons [Array<String>, nil] Filter conversations by their stored termination_reason (metadata.termination_reason). Repeat param to match any of several.
          # @param page_size [Integer, nil] Number of results per page. Max 50.
          # @param summary_mode [String, nil] Whether to include transcript summaries in the response.
          # @param conversation_initiation_source [String, nil]
          # @param text_only [Boolean, nil]
          # @param conversation_product_type [String, nil] Restrict results to a single conversation product surface.
          # @param branch_id [String, nil] Filter conversations by branch ID.
          # @param version_id [String, nil] Filter conversations by version ID.
          # @param topic_ids [Array<String>, nil] Filter conversations by topic IDs assigned during topic discovery.
          # @param sort_by [String, nil] Sort order for search results. 'search_score' sorts by search score, 'created_at' sorts by conversation start time.
          # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::MessagesSearchResponse]
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def text_search(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            query_params = {}
            query_params['text_query'] = params[:text_query] if params.key?(:text_query)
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
            query_params['exclude_statuses'] = params[:exclude_statuses] if params.key?(:exclude_statuses)
            query_params['termination_reasons'] = params[:termination_reasons] if params.key?(:termination_reasons)
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            query_params['summary_mode'] = params[:summary_mode] if params.key?(:summary_mode)
            query_params['conversation_initiation_source'] = params[:conversation_initiation_source] if params.key?(:conversation_initiation_source)
            query_params['text_only'] = params[:text_only] if params.key?(:text_only)
            query_params['conversation_product_type'] = params[:conversation_product_type] if params.key?(:conversation_product_type)
            query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
            query_params['version_id'] = params[:version_id] if params.key?(:version_id)
            query_params['topic_ids'] = params[:topic_ids] if params.key?(:topic_ids)
            query_params['sort_by'] = params[:sort_by] if params.key?(:sort_by)
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: 'v1/convai/conversations/messages/text-search',
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::MessagesSearchResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Search conversation transcripts by semantic similarity to surface relevant messages based on meaning and intent, rather than exact keyword matches
          #
          # @param text_query [String] The search query text for semantic similarity matching
          # @param agent_id [String, nil] Agent id (agent_…) or speech engine external id (seng_), resolved to the same underlying resource.
          # @param branch_id [String, nil] Filter conversations by branch ID.
          # @param page_size [Integer, nil] Number of results per page. Max 50.
          # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::MessagesSearchResponse]
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def search(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            query_params = {}
            query_params['text_query'] = params[:text_query] if params.key?(:text_query)
            query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
            query_params['branch_id'] = params[:branch_id] if params.key?(:branch_id)
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: 'v1/convai/conversations/messages/smart-search',
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::MessagesSearchResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HTTPValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end
        end
      end
    end
  end
end
