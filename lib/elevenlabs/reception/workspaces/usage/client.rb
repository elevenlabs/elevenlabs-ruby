# frozen_string_literal: true

require 'uri'

module Elevenlabs
  module Reception
    module Workspaces
      module Usage
        class Client
          def initialize(client:)
            @client = client
          end

          # Usage per channel over the window for each workspace attributed to the caller's reseller, with cursor-based pagination; a workspace with no usage has empty totals. On an enterprise contract usage counts by when it was recorded, the same windows ElevenLabs bills from; otherwise by when the conversation started
          #
          # @param start_unix [Integer] Start of the usage window, inclusive
          # @param end_unix [Integer] End of the usage window, exclusive
          # @param cursor [String, nil] Pagination cursor from previous response
          # @param page_size [Integer, nil] Number of workspaces per page
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ResellerWorkspacesUsageResponse]
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def list(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            query_params = {}
            query_params['start_unix'] = params[:start_unix] if params.key?(:start_unix)
            query_params['end_unix'] = params[:end_unix] if params.key?(:end_unix)
            query_params['cursor'] = params[:cursor] if params.key?(:cursor)
            query_params['page_size'] = params[:page_size] if params.key?(:page_size)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: 'v1/reception/reseller/workspaces/usage',
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ResellerWorkspacesUsageResponse.load(body) }
              result.validate! if result.respond_to?(:validate!)
              result
            else
              error_class = ::Elevenlabs::Errors::ResponseError.subclass_for_code(code)
              error_body = ::Elevenlabs::Errors::ResponseError.load_body(response.body, { 422 => ::Elevenlabs::Types::HttpValidationError }[code])
              raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
            end
          end

          # Usage per channel for one workspace over the window
          #
          # @param workspace_id [String] ID of the customer workspace. Returned when you provision one; list them with `GET /v1/reception/reseller/workspaces`.
          # @param start_unix [Integer] Start of the usage window, inclusive
          # @param end_unix [Integer] End of the usage window, exclusive
          # @param request_options [Hash] Per-request overrides (`:base_url`, headers, timeout and retries).
          # @return [::Elevenlabs::Types::ResellerWorkspaceUsage]
          # @raise [ArgumentError] A required path parameter is missing or empty.
          # @raise [::Elevenlabs::Errors::ResponseError] The API answered with a non-2xx status.
          def get(request_options: {}, **params)
            params = ::Elevenlabs::Internal::Types::Utils.normalize_keys(params)
            raise ArgumentError, 'missing keyword: :workspace_id' if params[:workspace_id].to_s.empty?
            query_params = {}
            query_params['start_unix'] = params[:start_unix] if params.key?(:start_unix)
            query_params['end_unix'] = params[:end_unix] if params.key?(:end_unix)
            request = ::Elevenlabs::Internal::JSON::Request.new(
              base_url: request_options[:base_url],
              method: 'GET',
              path: "v1/reception/reseller/workspaces/#{URI.encode_uri_component(params[:workspace_id].to_s)}/usage",
              query: query_params,
              request_options: request_options,
            )
            response = @client.send(request)
            code = response.code.to_i
            if code.between?(200, 299)
              result = ::Elevenlabs::Internal::Http::ResponseBody.decode(response) { |body| ::Elevenlabs::Types::ResellerWorkspaceUsage.load(body) }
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
