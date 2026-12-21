# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Agents
    module TriageTickets
      class Client
        def initialize(client:)
          @client = client
        end

        # List an agent's issues, ordered by most recently created first unless sorted by priority. These are issues about the agent's own performance on a conversation (to work on with Architect), not issues an agent opens for end users.
        # @deprecated
        #
        # @param agent_id [String]
        # @param page_size [Integer, nil] How many agent issues to return. Can not exceed 100.
        # @param conversation_id [String, nil] Filter agent issues by conversation id.
        # @param status [String, nil] Filter agent issues by status.
        # @param sources [Array<String>, nil] Filter agent issues by how they were raised (qa, agent, manual). Repeat the parameter to filter by multiple sources.
        # @param priorities [Array<String>, nil] Filter agent issues by priority. Repeat the parameter to filter by multiple priorities.
        # @param sort_by [String, nil] Order by most recently created, by priority (most urgent first, then most recently created), by most recently reported (the newest report merged into the agent issue, else its creation), or by report count (most reports merged into the agent issue first, then most recently created).
        # @param owner_user_id [String, nil] Filter agent issues by creator. Use 'agent' for agent-raised issues.
        # @param assignee_user_id [String, nil] Filter agent issues by assignee. Use 'unassigned' for issues with no assignee.
        # @param label [String, nil] Filter agent issues by an exact label.
        # @param merged_into_issue_id [String, nil] Filter agent issues merged into this issue.
        # @param merged_into_ticket_id [String, nil] Deprecated: use `merged_into_issue_id`.
        # @param search [String, nil] Case-insensitive free-text search across the agent issue's title, description, comments, and turn comments.
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetAgentIssuesPageResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
          query_params = {}
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['conversation_id'] = params[:conversation_id] if params.key?(:conversation_id)
          query_params['status'] = params[:status] if params.key?(:status)
          query_params['sources'] = params[:sources] if params.key?(:sources)
          query_params['priorities'] = params[:priorities] if params.key?(:priorities)
          query_params['sort_by'] = params[:sort_by] if params.key?(:sort_by)
          query_params['owner_user_id'] = params[:owner_user_id] if params.key?(:owner_user_id)
          query_params['assignee_user_id'] = params[:assignee_user_id] if params.key?(:assignee_user_id)
          query_params['label'] = params[:label] if params.key?(:label)
          query_params['merged_into_issue_id'] = params[:merged_into_issue_id] if params.key?(:merged_into_issue_id)
          query_params['merged_into_ticket_id'] = params[:merged_into_ticket_id] if params.key?(:merged_into_ticket_id)
          query_params['search'] = params[:search] if params.key?(:search)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/triage-tickets",
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetAgentIssuesPageResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Manually raise a follow-up issue against an agent, not tied to any conversation (for example a task like 'add the KB about X'). Without a title, one is derived from the comment. Requires viewer access to the agent.
        # @deprecated
        #
        # @param agent_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::CreateManualIssueRequestModel}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create_manual(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
          request_body = ::Elevenlabs::Types::CreateManualIssueRequestModel.new(params.except(:agent_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/triage-tickets",
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # List agent issues across every agent in the workspace, ordered by most recently created first. Use this to build a workspace-wide view (for example, issues assigned to the caller). Supports the same filters, sorting and search as the per-agent endpoint. Issues for agents the caller cannot access are omitted.
        # @deprecated
        #
        # @param page_size [Integer, nil] How many agent issues to return. Can not exceed 100.
        # @param agent_id [String, nil] Only issues for this agent.
        # @param conversation_id [String, nil] Filter agent issues by conversation id.
        # @param status [String, nil] Filter agent issues by status.
        # @param sources [Array<String>, nil] Filter agent issues by how they were raised (qa, agent, manual). Repeat the parameter to filter by multiple sources.
        # @param priorities [Array<String>, nil] Filter agent issues by priority. Repeat the parameter to filter by multiple priorities.
        # @param sort_by [String, nil] Order by most recently created, by priority (most urgent first, then most recently created), by most recently reported (the newest report merged into the agent issue, else its creation), or by report count (most reports merged into the agent issue first, then most recently created).
        # @param owner_user_id [String, nil] Filter agent issues by creator. Use 'agent' for agent-raised issues.
        # @param assignee_user_id [String, nil] Filter agent issues by assignee. Use 'unassigned' for issues with no assignee.
        # @param label [String, nil] Filter agent issues by an exact label.
        # @param merged_into_issue_id [String, nil] Filter agent issues merged into this issue.
        # @param merged_into_ticket_id [String, nil] Deprecated: use `merged_into_issue_id`.
        # @param search [String, nil] Case-insensitive free-text search across the agent issue's title, description, comments, and turn comments.
        # @param cursor [String, nil] Used for fetching next page. Cursor is returned in the response.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::GetAgentIssuesPageResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list_for_workspace(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['conversation_id'] = params[:conversation_id] if params.key?(:conversation_id)
          query_params['status'] = params[:status] if params.key?(:status)
          query_params['sources'] = params[:sources] if params.key?(:sources)
          query_params['priorities'] = params[:priorities] if params.key?(:priorities)
          query_params['sort_by'] = params[:sort_by] if params.key?(:sort_by)
          query_params['owner_user_id'] = params[:owner_user_id] if params.key?(:owner_user_id)
          query_params['assignee_user_id'] = params[:assignee_user_id] if params.key?(:assignee_user_id)
          query_params['label'] = params[:label] if params.key?(:label)
          query_params['merged_into_issue_id'] = params[:merged_into_issue_id] if params.key?(:merged_into_issue_id)
          query_params['merged_into_ticket_id'] = params[:merged_into_ticket_id] if params.key?(:merged_into_ticket_id)
          query_params['search'] = params[:search] if params.key?(:search)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/convai/triage-tickets',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::GetAgentIssuesPageResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Raise an issue about an agent's performance on a conversation, to work on with Architect. Provide an overall comment and/or turn-level comments describing what went wrong.
        # @deprecated
        #
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::CreateAgentIssueRequestModel}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def create(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          request_body = ::Elevenlabs::Types::CreateAgentIssueRequestModel.new(params)
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: 'v1/convai/triage-tickets',
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # All non-service-account workspace members, each flagged with whether they currently have at least viewer access to the agent. Members without access are included (not filtered out) so the UI can offer them as an assignee and prompt to grant access first.
        # @deprecated
        #
        # @param agent_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [Array<::Elevenlabs::Types::AssignableUserResponseModel>]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list_assignable_users(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/triage-tickets/assignable-users",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Internal::Types::Array[::Elevenlabs::Types::AssignableUserResponseModel].coerce(::JSON.parse(body, symbolize_names: false)) }
            result&.each { |item| item.validate! if item.respond_to?(:validate!) }
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Get an agent issue by ID.
        # @deprecated
        #
        # @param agentqa_ticket_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agentqa_ticket_id' if params[:agentqa_ticket_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/convai/triage-tickets/#{URI.encode_uri_component(params[:agentqa_ticket_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Update an agent issue's title, comment, status, priority, labels, and/or assignee. Requires viewer access to the issue's agent.
        # @deprecated
        #
        # @param agentqa_ticket_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::PatchAgentIssueRequestModel}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def update(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agentqa_ticket_id' if params[:agentqa_ticket_id].to_s.empty?
          request_body = ::Elevenlabs::Types::PatchAgentIssueRequestModel.new(params.except(:agentqa_ticket_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'PATCH',
            path: "v1/convai/triage-tickets/#{URI.encode_uri_component(params[:agentqa_ticket_id].to_s)}",
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Delete an agent issue. Restricted to the issue creator or a workspace admin.
        # @deprecated
        #
        # @param agentqa_ticket_id [String]
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [nil]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def delete(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agentqa_ticket_id' if params[:agentqa_ticket_id].to_s.empty?
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'DELETE',
            path: "v1/convai/triage-tickets/#{URI.encode_uri_component(params[:agentqa_ticket_id].to_s)}",
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          return if code.between?(200, 299)

          error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
          error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end

        # Append a comment discussing how to resolve the agent issue. Requires viewer access to the issue's agent.
        # @deprecated
        #
        # @param agentqa_ticket_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::AddIssueCommentRequestModel}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def add_comment(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agentqa_ticket_id' if params[:agentqa_ticket_id].to_s.empty?
          request_body = ::Elevenlabs::Types::AddIssueCommentRequestModel.new(params.except(:agentqa_ticket_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/triage-tickets/#{URI.encode_uri_component(params[:agentqa_ticket_id].to_s)}/comments",
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Merge other open issues of the same agent into this pending, in-progress, or resolved one. Their conversations move onto this issue, its priority is raised to the highest among them, and they are kept with status 'merged'. Requires viewer access to the issue's agent.
        # @deprecated
        #
        # @param agentqa_ticket_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::MergeAgentIssuesRequestModel}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def merge(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agentqa_ticket_id' if params[:agentqa_ticket_id].to_s.empty?
          request_body = ::Elevenlabs::Types::MergeAgentIssuesRequestModel.new(params.except(:agentqa_ticket_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/triage-tickets/#{URI.encode_uri_component(params[:agentqa_ticket_id].to_s)}/merge",
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Append a turn-level comment to an agent issue. Requires viewer access to the issue's agent.
        # @deprecated
        #
        # @param agentqa_ticket_id [String]
        # @param params [Hash] The request body fields, passed as keyword arguments; see {::Elevenlabs::Types::AddTurnCommentRequestModel}.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::AgentIssueResponseModel]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def add_turn_comment(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :agentqa_ticket_id' if params[:agentqa_ticket_id].to_s.empty?
          request_body = ::Elevenlabs::Types::AddTurnCommentRequestModel.new(params.except(:agentqa_ticket_id))
          request_body.validate! if request_body.respond_to?(:validate!)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'POST',
            path: "v1/convai/triage-tickets/#{URI.encode_uri_component(params[:agentqa_ticket_id].to_s)}/turn-comments",
            body: request_body.to_h,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::AgentIssueResponseModel.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
