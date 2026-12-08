# frozen_string_literal: true

module Elevenlabs
  module Workspace
    module AuditLogs
      class Client
        def initialize(client:)
          @client = client
        end

        # Returns the audit log for the workspace. Requires enterprise tier and the audit_log_read permission.
        #
        # @param limit [Integer, nil] Maximum number of entries per page
        # @param cursor [String, nil] Cursor for the next page (from previous response)
        # @param time_from_unix_ms [Integer, nil] Only include entries at or after this time (ms since epoch)
        # @param time_to_unix_ms [Integer, nil] Only include entries at or before this time (ms since epoch)
        # @param actor_uid [String, nil] Filter by actor user ID
        # @param class_name [String, nil] Filter by OCSF event class name
        # @param activity_name [String, nil] Filter by audit activity name
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::WorkspaceAuditLogsPageResponse]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['limit'] = params[:limit] if params.key?(:limit)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          query_params['time_from_unix_ms'] = params[:time_from_unix_ms] if params.key?(:time_from_unix_ms)
          query_params['time_to_unix_ms'] = params[:time_to_unix_ms] if params.key?(:time_to_unix_ms)
          query_params['actor_uid'] = params[:actor_uid] if params.key?(:actor_uid)
          query_params['class_name'] = params[:class_name] if params.key?(:class_name)
          query_params['activity_name'] = params[:activity_name] if params.key?(:activity_name)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/workspace/audit-logs',
            query: query_params,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::WorkspaceAuditLogsPageResponse.load(body) }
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
