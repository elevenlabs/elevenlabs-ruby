# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Reception
    module Receptionists
      module Conversations
        class Client
          def initialize(client:)
            @client = client
          end

          # Page through one receptionist's conversations, newest first.
          #
          # @param agent_id [String] ID of the receptionist. List them with `GET /v1/reception/customer-facing-agents`.
          # @param cursor [String, nil] Pagination cursor from previous response
          # @param page_size [Integer, nil] Number of conversations per page
          # @param call_start_after_unix [Integer, nil] Only conversations that started after this Unix time
          # @param call_start_before_unix [Integer, nil] Only conversations that started before this Unix time
          # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ReceptionConversationsPage]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def list(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :agent_id' if params[:agent_id].to_s.empty?
            query_params = {}
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            query_params['call_start_after_unix'] = params[:call_start_after_unix] if params.key?(:call_start_after_unix)
            query_params['call_start_before_unix'] = params[:call_start_before_unix] if params.key?(:call_start_before_unix)
            headers = {}
            headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/reception/customer-facing-agents/#{URI.encode_uri_component(params[:agent_id].to_s)}/conversations",
              query: query_params,
              headers: headers,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionConversationsPage.load(body) }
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
end
