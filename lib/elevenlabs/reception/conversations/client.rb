# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Reception
    module Conversations
      class Client
        def initialize(client:)
          @client = client
        end

        # Page through the workspace's receptionist conversations, newest first.
        #
        # @param agent_id [String, nil] Only this receptionist's conversations
        # @param cursor [String, nil] Pagination cursor from previous response
        # @param page_size [Integer, nil] Number of conversations per page
        # @param call_start_after_unix [Integer, nil] Only conversations that started after this Unix time
        # @param call_start_before_unix [Integer, nil] Only conversations that started before this Unix time
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ReceptionConversationsPage]
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def list(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          query_params = {}
          query_params['agent_id'] = params[:agent_id] if params.key?(:agent_id)
          query_params['cursor'] = params[:cursor] if params.key?(:cursor)
          query_params['page_size'] = params[:page_size] if params.key?(:page_size)
          query_params['call_start_after_unix'] = params[:call_start_after_unix] if params.key?(:call_start_after_unix)
          query_params['call_start_before_unix'] = params[:call_start_before_unix] if params.key?(:call_start_before_unix)
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: 'v1/reception/conversations',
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

        # Read one conversation with its transcript, and the messages and knowledge gaps it left.
        #
        # @param conversation_id [String] ID of the conversation.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @return [::Elevenlabs::Types::ReceptionConversationDetail]
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/reception/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}",
            headers: headers,
            request_options: request_options,
          )
          response = @client.send(request)
          code = response.code.to_i
          if code.between?(200, 299)
            result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ReceptionConversationDetail.load(body) }
            result.validate! if result.respond_to?(:validate!)
            result
          else
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end

        # Stream the conversation's recording.
        #
        # Returns a lazy, single-use Enumerator of the response body as binary chunks. The request is sent
        # on the first iteration and each chunk is yielded as it arrives, so playback or a file write can
        # start before the server has finished. `read` on the Enumerator returns the whole body as one
        # binary String. A non-2xx response raises its typed error from the first iteration or `read`, not
        # from this call.
        #
        # @return [Enumerator]
        # @param conversation_id [String] ID of the conversation.
        # @param xi_workspace_id [String] The customer workspace a reseller's API key acts on.
        # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
        # @raise [ArgumentError] A required path parameter is missing or empty.
        # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
        def get_recording(request_options: {}, **params)
          params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
          raise ArgumentError, 'missing keyword: :conversation_id' if params[:conversation_id].to_s.empty?
          headers = {}
          headers['xi-workspace-id'] = ::Elevenlabs::Internal::Types::Utils.simple_param(params[:xi_workspace_id]) if params.key?(:xi_workspace_id)
          request = ::Elevenlabs::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: 'GET',
            path: "v1/reception/conversations/#{URI.encode_uri_component(params[:conversation_id].to_s)}/recording",
            accept: 'audio/mpeg',
            headers: headers,
            request_options: request_options,
          )
          ::Elevenlabs::Internal::Http::ByteStream.decode(@client, request) do |response|
            code = response.code.to_i
            error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
            error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
            raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
          end
        end
      end
    end
  end
end
